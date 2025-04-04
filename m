From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 04 Apr 2025 13:29:35 +0000
Message-ID: <395991.rc2028820014@nixpkgs.nixlore.dev>
In-Reply-To: <395991.rc2028818564@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev> <395991.rc2028818564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#discussion_r2028820014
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

@mrcjkb yes or no should it be set-default or just --set. Doesnt really matter to me. Maybe it should work actually.

Because a lot of people end up using pkgs.neovim like its neovim-unwrapped tbh so... yeah maybe --set-default is good.
