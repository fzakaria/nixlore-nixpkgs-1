From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Wed, 05 Jun 2024 19:22:14 +0000
Message-ID: <278982.rc1628326799@nixpkgs.nixlore.dev>
In-Reply-To: <278982.patch.c4d2c90da060@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.patch.c4d2c90da060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1628326799
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peering-manager.nix b/nixos/modules/services/web-apps/peering-manager.nix
> @@ -171,9 +199,18 @@ in {
> [...]
> -      plugins = lib.mkIf cfg.enableLdap (ps: [ ps.django-auth-ldap ]);
> +      plugins = lib.mkIf (cfg.enableLdap || cfg.enableOidc) (ps: [
> +        (lib.mkIf cfg.enableLdap ps.django-auth-ldap)
> +
> +        (lib.mkIf cfg.enableOidc ps.mozilla-django-oidc)
> +        (lib.mkIf cfg.enableOidc ps.pyopenssl)
> +        (lib.mkIf cfg.enableOidc ps.josepy)
> +      ]);

Let's squash this a little bit:
```suggestion
      plugins = lib.mkIf (cfg.enableLdap || cfg.enableOidc) (ps: 
        (lib.optionals cfg.enableLdap [ ps.django-auth-ldap ]) ++
        (lib.optionals cfg.enableOidc (with ps; [ mozilla-django-oidc pyopenssl josepy ]))
      );
```
