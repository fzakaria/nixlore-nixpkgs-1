From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 23 May 2025 01:14:46 +0000
Message-ID: <395991.rc2103630677@nixpkgs.nixlore.dev>
In-Reply-To: <395991.rc2103587339@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev> <395991.rc2103587339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#discussion_r2103630677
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
> +            "--set-default"
> +            "VIMINIT"
> +            "lua dofile([[${writeText "init.lua" rcContent}]])"

Hmmm

I think we should use `'` instead of `[[`

writeText will never give us a path containing `'` but it might give us one containing `]]`, (although not in this case because we didnt put any `]]` in the filename, so it doesn't actually matter)

more validation than that is unneccessary.
