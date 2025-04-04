From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 04 Apr 2025 12:20:40 +0000
Message-ID: <395991.rc2028706205@nixpkgs.nixlore.dev>
In-Reply-To: <395991.rc2028668070@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev> <395991.rc2028668070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#discussion_r2028706205
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -193,8 +193,9 @@ let
>              "${placeholder "out"}/rplugin.vim"
>            ]
>            ++ lib.optionals finalAttrs.wrapRc [
> -            "--add-flags"
> -            "-u ${writeText "init.lua" rcContent}"
> +            "--set"
> +            "VIMINIT"
> +            "lua dofile([[${writeText "init.lua" rcContent}]])"

for what its worth, nixCats does this and it works well. VIMINIT is called in step b of the quoted section, in the same place a normal user init.lua would be sourced. It is techincally most accurate.

https://github.com/BirdeeHub/nixCats-nvim/blob/0bb051b15e2c2bd4d63532317a84ca24740c0d1c/builder/wrapper.nix#L121

Im calling a global because the file is already cached to get the user config directory for adding to runtime path in the --cmd flag I supply, but the PR does the same thing basically for wrapNeovim and wrapNeovimUnstable (as wrapNeovim still calls wrapNeovimUnstable I believe)

It was an easy change to add here and good for accuracy so I figured I would do it.
