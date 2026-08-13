# frozen_string_literal: true

require 'base64'
require 'rbnacl'

# Encrypt and Decrypt from Database
class SignedMessage
  # Call setup once to pass in config variable with SIGNING_KEY attribute
  def self.setup(config)
    @signing_key = Base64.strict_decode64(config.SIGNING_KEY)
  end

  def self.sign(message)
    payload = message.to_json.b
    signature = RbNaCl::SigningKey.new(@signing_key)
                                  .sign(payload)
                                  .then { |sig| Base64.strict_encode64(sig) }

    { data: message, signature: }
  end
end
