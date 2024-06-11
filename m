From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.mozilla-django-oidc: init at 4.0.1; peering-manager: add oidc support
Date: Tue, 11 Jun 2024 18:54:37 +0000
Message-ID: <278982.rc1635344922@nixpkgs.nixlore.dev>
In-Reply-To: <278982.patch.c4d2c90da060@nixpkgs.nixlore.dev>
References: <278982@nixpkgs.nixlore.dev> <278982.patch.c4d2c90da060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278982#discussion_r1635344922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peering-manager.nix b/nixos/modules/services/web-apps/peering-manager.nix
> @@ -173,7 +193,10 @@ in {
>            PEERINGDB_API_KEY = file.readline()
>        '';
>  
> -      plugins = lib.mkIf cfg.enableLdap (ps: [ ps.django-auth-ldap ]);
> +      plugins = lib.mkIf (cfg.enableLdap || cfg.enableOidc) (ps:
> +        (lib.optionals cfg.enableLdap [ ps.django-auth-ldap ]) ++
> +        (lib.optionals cfg.enableOidc (with ps; [ mozilla-django-oidc pyopenssl josepy ]))
> +      );

```suggestion
      plugins = (ps:
        (lib.optionals cfg.enableLdap [ ps.django-auth-ldap ]) ++
        (lib.optionals cfg.enableOidc (with ps; [ mozilla-django-oidc pyopenssl josepy ]))
      );
```
there should be no drawback when returning an empty list
