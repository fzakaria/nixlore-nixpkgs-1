From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make luaPackages.sqlite work out of the box
Date: Wed, 05 Jun 2024 09:20:51 +0000
Message-ID: <315732.rc1627342922@nixpkgs.nixlore.dev>
In-Reply-To: <315732.patch.33aa75a8c54c@nixpkgs.nixlore.dev>
References: <315732@nixpkgs.nixlore.dev> <315732.patch.33aa75a8c54c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315732#discussion_r1627342922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -678,9 +678,15 @@ in
>      doCheck = true;
>      nativeCheckInputs = [ final.plenary-nvim neovim-unwrapped ];
>  
> +    # the plugin loads the library from either the LIBSQLITE env
> +    # or the vim.g.sqlite_clib_path variable.
> +    postPatch = ''
> +      substituteInPlace lua/sqlite/defs.lua \
> +        --replace-fail "path = vim.g.sqlite_clib_path" 'path = vim.g.sqlite_clib_path or  "${sqlite.out}/lib/libsqlite3${stdenv.hostPlatform.extensions.sharedLibrary}"'

Shouldn't this rather use lib.getLib?
