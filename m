From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zipline: 3.7.13 -> 4.0.0
Date: Wed, 19 Feb 2025 22:22:52 +0000
Message-ID: <382884.rc1962454048@nixpkgs.nixlore.dev>
In-Reply-To: <382884.patch.5309357c3ea1@nixpkgs.nixlore.dev>
References: <382884@nixpkgs.nixlore.dev> <382884.patch.5309357c3ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382884#discussion_r1962454048
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zipline.nix b/nixos/modules/services/web-apps/zipline.nix
> @@ -74,7 +75,7 @@ in
>  
>    config = lib.mkIf cfg.enable {
>      services.zipline.settings = {
> -      CORE_DATABASE_URL = lib.mkIf cfg.database.createLocally "postgresql://zipline@localhost/zipline?host=/run/postgresql";
> +      DATABASE_URL = lib.mkIf cfg.database.createLocally "postgresql://zipline@localhost/zipline?host=/run/postgresql";
>        DATASOURCE_LOCAL_DIRECTORY = lib.mkDefault "/var/lib/zipline/uploads"; # created automatically by zipline
>      };

```suggestion
      DATASOURCE_TYPE = lib.mkDefault "local";
    };
```
