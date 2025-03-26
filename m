From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.10.4 -> 0.11.0
Date: Wed, 26 Mar 2025 13:25:52 +0000
Message-ID: <393390.rc2014142134@nixpkgs.nixlore.dev>
In-Reply-To: <393390.patch.2b876ec04bb8@nixpkgs.nixlore.dev>
References: <393390@nixpkgs.nixlore.dev> <393390.patch.2b876ec04bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393390#discussion_r2014142134
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -198,13 +198,15 @@ stdenv.mkDerivation (
> [...]
> -        "-DUSE_BUNDLED=OFF"
> +        (lib.cmakeBool "USE_BUNDLED" false)
> +      ]
> +      ++ lib.optionals (!lua.pkgs.isLuaJIT) [
> +        (lib.cmakeBool "PREFER_LUA" true)
>        ]
> -      ++ lib.optional (!lua.pkgs.isLuaJIT) "-DPREFER_LUA=ON"
>        ++ lib.optionals lua.pkgs.isLuaJIT [

maybe it's clearer writing this as an if/else ? ` if luajit then  ... else [ "-DPREFER_LUA=ON"] `
