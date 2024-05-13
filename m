From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Mon, 13 May 2024 18:11:55 +0000
Message-ID: <299309.c2108501250@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2108501250
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. Thank you for your work.

I have upgraded my self-hosted setup and everything seems to be working fine after adjustments for removed options.

Regarding replacement of `oidcIssuerPrivateKeyFile`

> Updated again the module due to other options having problems with the new settings:
>
>     * `secrets.oidcIssuerPrivateKeyFile` has been removed
>
>       * Authelia now does not allow setting this using env variable, but by setting `identity_providers.oidc.jwks.key` (`jwks` being an array)
>       * Authelia advises using a file filter as such:
>         ```yaml
>         identity_providers:
>           oidc:
>             jwks:
>               - key: {{ secret "/config/jwks/rsa.2048.pem" | mindent 10 "|" | msquote }}
>         ```
>       * However, this way of doing does not seem to work with the Nix -> YAML conversion
>       * So the most secure way I found of setting this is by using `services.authelia.<name>.settingsFiles`, and using a file that is only readable by the authelia user (for example, in my conf, I use [agenix](https://github.com/ryantm/agenix))

There are 2 issues for using approach from Authelia docs.

First, to enable template support in config files one have to launch Authelia with env variable `X_AUTHELIA_CONFIG_FILTERS=template`, see https://www.authelia.com/reference/guides/templating/#enable-templating

Second, when trying to generate this YAML section using nix
```
identity_providers = {
    oidc = {
        jwks = [
            {
                key_id = "main";
                key = ''{{ secret "/run/secrets/authelia/jwk_rsa_key.pem" | mindent 10 "|" | msquote }}'';
            }
        ];
    };
};
```
The resulting YAML config looks like this: closing braces for some reason are placed on a new line. Authelia doesn't expand the template and instead tries to read the key directly.
```
jwks:
    - key: '{{ secret "/run/secrets/authelia/jwk_rsa_key.pem" | mindent 10 "|" | msquote
        }}'
```
My solution is similar to yours.

I set env variable `X_AUTHELIA_CONFIG_FILTERS=template` in systemd service config.  Then use additional config
```
identity_providers:
  oidc:
    jwks:
      - key: {{ secret "/run/secrets/authelia/jwk_rsa_key.pem" | mindent 10 "|" | msquote }}
```
and load it via `settingsFiles` option. Where `/run/secrets/authelia/jwk_rsa_key.pem` is a secret file managed by sops-nix.
