From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 04 Apr 2025 12:17:41 +0000
Message-ID: <395991.rc2028701656@nixpkgs.nixlore.dev>
In-Reply-To: <395991.rc2028668070@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev> <395991.rc2028668070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#discussion_r2028701656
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

> With -u, VIMINIT is skipped and never checked anyway.

^

The problem with -u is it skips ALL that stuff.

Previously it was completely irrelevant

Now, they can set it again in a later wrapper arg and it will overwrite I think?

The generatedWrapperArgs is after that one, which users can pass stuff to.

So the effect is that users of pkgs.wrapNeovim can actually overwrite that now.
