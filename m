From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Wed, 05 Jun 2024 11:03:36 +0000
Message-ID: <278982.rc1627529644@nixpkgs.nixlore.dev>
In-Reply-To: <278982.patch.c4d2c90da060@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.patch.c4d2c90da060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1627529644
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peering-manager.nix b/nixos/modules/services/web-apps/peering-manager.nix
> @@ -172,8 +192,16 @@ in {
> [...]
> +      #  with open("${cfg.oidcSecretFile}", "r") as file:
> +      #    OIDC_RP_CLIENT_SECRET = file.readline()
> +      #'';
> +
> +      plugins = lib.mkIf (cfg.enableLdap || cfg.enableOidc) (ps: [
> +        (lib.mkIf cfg.enableLdap ps.django-auth-ldap)
> +        (lib.mkIf cfg.enableOidc ps.mozilla-django-oidc)
> +      ]);

This should fix your OpenSSL issue:
```suggestion
      plugins = lib.mkIf (cfg.enableLdap || cfg.enableOidc) (ps: [
        (lib.mkIf cfg.enableLdap ps.django-auth-ldap)
        (lib.mkIf cfg.enableOidc ps.mozilla-django-oidc)
        (lib.mkIf cfg.enableOidc ps.pyopenssl)
      ]);
```
