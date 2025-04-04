From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 04 Apr 2025 11:52:35 +0000
Message-ID: <395991.rc2028668070@nixpkgs.nixlore.dev>
In-Reply-To: <395991.patch.79794e292f6d@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev> <395991.patch.79794e292f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#discussion_r2028668070
X-GitHub-Login: mrcjkb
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

question: The general idea of using `VIMINIT` instead of `-u` seems reasonable to me.
But what if the user has set `VIMINIT`? This implementation will ignore that and use the generated init.lua instead. Perhaps the wrapper should only set `VIMINIT` if it isn't already set?
