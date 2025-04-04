From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 04 Apr 2025 12:54:29 +0000
Message-ID: <395991.rc2028763460@nixpkgs.nixlore.dev>
In-Reply-To: <395991.rc2028668070@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev> <395991.rc2028668070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#discussion_r2028763460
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

if they set it in the wrapper it will overwrite.

Do we want it to work at runtime or not is the question.

In nixCats it worked better to do it the way I did it because theres already settings for that, but wrapNeovim is a different thing entirely and it can work entirely differently here, but I figured I would share the thing that I learned about so we can discuss, because accuracy and supporting project local config files seemed like a good idea.

When you set vim.o.exrc = true

it will run one of the menitoned files in the current dir

it does a little security warning like "do you trust this file" first too the first time and doesnt after that for that file.
