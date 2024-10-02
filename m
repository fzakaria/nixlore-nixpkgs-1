From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Wed, 02 Oct 2024 22:24:06 +0000
Message-ID: <344541.rc1785308860@nixpkgs.nixlore.dev>
In-Reply-To: <344541.rc1780186682@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.rc1780186682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1785308860
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -40,22 +47,59 @@ let
> [...]
>  
>      finalPackdir = neovimUtils.packDir packpathDirs;
>  
>      rcContent = ''
>        ${luaRcContent}
> -    '' + lib.optionalString (!isNull neovimRcContent) ''
> -      vim.cmd.source "${writeText "init.vim" neovimRcContent}"
> +    '' + lib.optionalString (!isNull neovimRcContent') ''

didn't know about that: do you have a reference ? isNull is a builtins so I am surprised it gets removed. But yeah np problem for changing it to `!= null`
