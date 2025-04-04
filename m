From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 04 Apr 2025 12:51:57 +0000
Message-ID: <395991.rc2028759781@nixpkgs.nixlore.dev>
In-Reply-To: <395991.rc2028668070@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev> <395991.rc2028668070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#discussion_r2028759781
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

I started writing it.

I dont like the look of `if VIMINIT env var is a string, eval the code in it` in my PRs necessarily XD

So, yeah thats the other thing to think about, if a user has asked nix to wrap their config, do we want them to randomly have that be possible?

And also it would be an extra check to an environment variable at startup.
