From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sun, 17 Nov 2024 15:12:44 +0000
Message-ID: <352277.rc1845487357@nixpkgs.nixlore.dev>
In-Reply-To: <352277.rc1845259619@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.rc1845259619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1845487357
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -694,13 +757,34 @@ in
> [...]
>        mkdir -p $target/binaries/${tabnine.version}
>        ln -s ${tabnine}/bin/ $target/binaries/${tabnine.version}/${tabnine.passthru.platform}
>      '';
> +    # NOTE:  E5108: Error executing lua ...ugin-compe-tabnine-2021-09-14/lua/compe_tabnine/init.lua:67: attempt to index local 'latest' (a nil value)
> +    #...ugin-compe-tabnine-2021-09-14/lua/compe_tabnine/init.lua:67: in function 'binary'
> +    #...ugin-compe-tabnine-2021-09-14/lua/compe_tabnine/init.lua:213: in function '_on_exit'
> +    #...ugin-compe-tabnine-2021-09-14/lua/compe_tabnine/init.lua:110: in function <...ugin-compe-tabnine-2021-09-14/lua/compe_tabnine/init.lua:107>
> +    nvimRequireCheck = "false";

The plugin [appears to be archived](https://github.com/tzachar/compe-tabnine). 
nvim-compe was an old predecessor to nvim-cmp.
So it's very likely to be broken.
