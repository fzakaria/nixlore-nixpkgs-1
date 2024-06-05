From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Wed, 05 Jun 2024 19:29:34 +0000
Message-ID: <278982.rc1628336000@nixpkgs.nixlore.dev>
In-Reply-To: <278982.rc1628326538@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.rc1628326538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1628336000
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peering-manager.nix b/nixos/modules/services/web-apps/peering-manager.nix
> @@ -171,9 +199,18 @@ in {
>        '' + lib.optionalString (cfg.peeringdbApiKeyFile != null) ''
>          with open("${cfg.peeringdbApiKeyFile}", "r") as file:
>            PEERINGDB_API_KEY = file.readline()
> +      '' + lib.optionalString (cfg.enableOidc && cfg.oidcSecretFile != null) ''
> +        with open("${cfg.oidcSecretFile}", "r") as file:
> +          OIDC_RP_CLIENT_SECRET = file.readline()

I don't like encrypting a whole file of information that can be added to the Nix store. It improves transparency and helps others to take a configuration from someone else, in my opinion.
I prefer using it e.g. like this:
```nix

        enableOidc = true;
        oidcConfigPath = (pkgs.writeText "oidc-config.py" ''
          # CLIENT_ID and SECRET are required to authenticate against the provider
          OIDC_RP_CLIENT_ID = "test"

          # The following two may be required depending on your provider,
          # check the configuration endpoint for JWKS information
          OIDC_RP_SIGN_ALGO = "RS256";
          OIDC_OP_JWKS_ENDPOINT = "https://example.com/realms/main/protocol/openid-connect/certs"

          # Refer to the configuration endpoint of your provider
          OIDC_OP_AUTHORIZATION_ENDPOINT = "https://example.com/realms/main/protocol/openid-connect/auth"
          OIDC_OP_TOKEN_ENDPOINT = "https://example.com/realms/main/protocol/openid-connect/token"
          OIDC_OP_USER_ENDPOINT = "https://example.com/realms/main/protocol/openid-connect/userinfo"

          # Set these to the base path of your Peering Manager installation
          LOGIN_REDIRECT_URL = "https://192.168.10.109:8080"
          LOGOUT_REDIRECT_URL = "https://192.168.10.109:8080"

          # If this is True, new users will be created if not yet existing.
          OIDC_CREATE_USER = True
        '');
        oidcSecretFile = sops.secrets."peering-manager/oidc".path;
```

~~I need to test it, but I don't think it's nessesary that it's in `oidc_config.py`. The files should be evaluated in `settings.py` and then merged anyway:~~
```py
try:
    from peering_manager.oidc_config import *

    OIDC_CONFIGURED = True
except ImportError:
    OIDC_CONFIGURED = False
```

But thanks for the hint.
