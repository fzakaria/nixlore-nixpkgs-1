From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 09 Apr 2024 19:14:41 +0000
Message-ID: <299309.c2045898077@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2045898077
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated again the module due to other options having problems with the new settings:
- `secrets.jwtSecretFile` was mapped to the `AUTHELIA_JWT_SECRET_FILE` env variable
  - It is now mapped to `AUTHELIA_IDENTITY_VALIDATION_RESET_PASSWORD_JWT_SECRET_FILE` (the newer setting)

- `secrets.oidcIssuerPrivateKeyFile` has been removed
  - Authelia now does not allow setting this using env variable, but by setting `identity_providers.oidc.jwks.key` (`jwks` being an array)
  - Authelia advises using a file filter as such:
    ```yaml
    identity_providers:
      oidc:
        jwks:
          - key: {{ secret "/config/jwks/rsa.2048.pem" | mindent 10 "|" | msquote }}
    ```
  - However, this way of doing does not seem to work with the Nix -> YAML conversion
  - So the most secure way I found of setting this is by using `services.authelia.<name>.settingsFiles`, and using a file that is only readable by the authelia user (for example, in my conf, I use [agenix](https://github.com/ryantm/agenix))

Updated the manual & added an assertion in the same way as the previously removed options
