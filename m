From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Thu, 06 Jun 2024 05:55:30 +0000
Message-ID: <278982.rc1628814461@nixpkgs.nixlore.dev>
In-Reply-To: <278982.rc1628326538@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.rc1628326538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1628814461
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

First I tried adding it to the oidc-config.py using something like
```nix
        oidcConfigPath = (pkgs.writeText "oidc-config.py" ''
          # ...          
          with open("${sops.secrets."peering-manager/oidcSecret".path}", "r") as file:
              OIDC_RP_CLIENT_SECRET = file.readline()
        '');
```
which results also in errors, so I will have to implement it using sops templates:
```nix
    sops = {
      secrets = {
        "peering-manager/secretKey".owner = "peering-manager";
      } // (lib.optionalAttrs (config.my-service.peering-manager.oidc.domain != "") {
        "peering-manager/oidcSecret".owner = "peering-manager";
      });

      templates."peering-manager/oidc-config".content = ''
        # CLIENT_ID and SECRET are required to authenticate against the provider
        OIDC_RP_CLIENT_ID = "${config.my-service.peering-manager.oidc.clientId}"
        OIDC_RP_CLIENT_SECRET = ${config.sops.placeholder."peering-manager/oidcSecret"}

        # The following two may be required depending on your provider,
        # check the configuration endpoint for JWKS information
        OIDC_RP_SIGN_ALGO = "RS256";
        OIDC_OP_JWKS_ENDPOINT = "https://${config.my-service.peering-manager.oidc.domain}/realms/${config.my-service.peering-manager.oidc.realm}/protocol/openid-connect/certs"

        # Refer to the configuration endpoint of your provider
        OIDC_OP_AUTHORIZATION_ENDPOINT = "https://${config.my-service.peering-manager.oidc.domain}/realms/${config.my-service.peering-manager.oidc.realm}/protocol/openid-connect/auth"
        OIDC_OP_TOKEN_ENDPOINT = "https://${config.my-service.peering-manager.oidc.domain}/realms/${config.my-service.peering-manager.oidc.realm}/protocol/openid-connect/token"
        OIDC_OP_USER_ENDPOINT = "https://${config.my-service.peering-manager.oidc.domain}/realms/${config.my-service.peering-manager.oidc.realm}/protocol/openid-connect/userinfo"

        # Set these to the base path of your Peering Manager installation
        LOGIN_REDIRECT_URL = "https://${config.my-service.peering-manager.domain}"
        LOGOUT_REDIRECT_URL = "https://${config.my-service.peering-manager.domain}"

        # If this is True, new users will be created if not yet existing.
        OIDC_CREATE_USER = True
      '';
    };
    # ...
    services.peering-manager.oidcConfigPath = config.sops.templates."peering-manager/oidc-config".path;
```
which seams to work so far.
