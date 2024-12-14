From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: add neovimRequireCheckHook only when needed
Date: Sat, 14 Dec 2024 00:01:51 +0000
Message-ID: <364378.rc1884664057@nixpkgs.nixlore.dev>
In-Reply-To: <364378.patch.db44e254e11a@nixpkgs.nixlore.dev>
References: <364378@nixpkgs.nixlore.dev> <364378.patch.db44e254e11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364378#discussion_r1884664057
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
> @@ -488,34 +488,37 @@ rec {
> [...]
> -        vimPlugin = true;
> -      };
> -    });
> +        nativeCheckInputs =
> +          oldAttrs.nativeCheckInputs or [ ]
> +          ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
> +            [
> +              vimCommandCheckHook

Note that `vimCommandCheckHook` is written to also use `neovim-unwrapped`; check line 429.
