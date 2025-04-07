From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 07 Apr 2025 09:40:14 +0000
Message-ID: <375846.rc2030868468@nixpkgs.nixlore.dev>
In-Reply-To: <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r2030868468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,640 @@
> [...]
> +
> +    services.rundeck.database.port = lib.mkDefault (
> +      if cfg.database.type == "postgresql" then
> +        5432
> +      else if cfg.database.type == "mysql" then
> +        3306
> +      else
> +        0

```suggestion
      else
        null
```
probably a better idea than falling back to 0 which is sometimes used to determine any port in other software
