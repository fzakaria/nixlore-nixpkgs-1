From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: add neovimRequireCheckHook only when needed
Date: Sat, 14 Dec 2024 01:23:36 +0000
Message-ID: <364378.rc1884702647@nixpkgs.nixlore.dev>
In-Reply-To: <364378.rc1884694582@nixpkgs.nixlore.dev>
References: <364378@nixpkgs.nixlore.dev> <364378.rc1884694582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364378#discussion_r1884702647
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
> @@ -488,34 +488,37 @@ rec {
> [...]
> -    });
> +        nativeCheckInputs =
> +          oldAttrs.nativeCheckInputs or [ ]
> +          ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
> +            [
> +              vimCommandCheckHook
> +            ]
> +            ++ lib.optional (finalAttrs.finalPackage ? nvimRequireCheck) neovimRequireCheckHook

Looks like this just reverts https://github.com/NixOS/nixpkgs/pull/352277 essentially
