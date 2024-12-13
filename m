From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: add neovimRequireCheckHook only when needed
Date: Fri, 13 Dec 2024 22:56:28 +0000
Message-ID: <364378.rc1884627746@nixpkgs.nixlore.dev>
In-Reply-To: <364378.patch.db44e254e11a@nixpkgs.nixlore.dev>
References: <364378@nixpkgs.nixlore.dev> <364378.patch.db44e254e11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364378#discussion_r1884627746
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
> @@ -488,34 +488,37 @@ rec {
> [...]
> -      nativeCheckInputs =
> -        oldAttrs.nativeCheckInputs or [ ]
> -        ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> -          vimCommandCheckHook
> -          # many neovim plugins keep using buildVimPlugin
> -          neovimRequireCheckHook
> -        ];
> +        doCheck = oldAttrs.doCheck or true;

this is useful for buildNeovimPlugin mostly since buildVimPlugin sets it to true in this PR.
