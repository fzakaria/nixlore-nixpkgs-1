From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: fix lua_package_path
Date: Sat, 25 Nov 2023 18:31:16 +0000
Message-ID: <269957.rc1405195839@nixpkgs.nixlore.dev>
In-Reply-To: <269957.patch.cae592ffece1@nixpkgs.nixlore.dev>
References: <269957@nixpkgs.nixlore.dev> <269957.patch.cae592ffece1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269957#discussion_r1405195839
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1190,9 +1206,13 @@ in
> [...]
>      }) dependentCertNames;
>  
> -    services.nginx.additionalModules = optional cfg.recommendedBrotliSettings pkgs.nginxModules.brotli
> +    services.nginx.additionalModules = lib.optional cfg.recommendedBrotliSettings pkgs.nginxModules.brotli
>        ++ lib.optional cfg.recommendedZstdSettings pkgs.nginxModules.zstd;
>  
> +    services.nginx.hasLuaModule = lib.lists.any
> +      (mod: (lib.strings.match "lua" mod.name) != null)

i figured we would want this if either of `lua` or `lua-upstream` was added to `additionalModules` but i don't really know if that's correct.
