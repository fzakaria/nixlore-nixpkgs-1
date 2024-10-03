From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Thu, 03 Oct 2024 09:28:30 +0000
Message-ID: <344541.rc1785915451@nixpkgs.nixlore.dev>
In-Reply-To: <344541.rc1780186682@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.rc1780186682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1785915451
X-GitHub-Login: MattSturgeon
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

There's a warning on [Noogle](https://noogle.dev/f/builtins/isNull) and [nix.dev](https://nix.dev/manual/nix/2.18/language/builtins#builtins-isNull). Not a big deal but better to avoid usage if possible 🙂
