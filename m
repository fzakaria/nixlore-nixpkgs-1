From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: add neovimRequireCheckHook only when needed
Date: Sat, 14 Dec 2024 01:11:34 +0000
Message-ID: <364378.rc1884694582@nixpkgs.nixlore.dev>
In-Reply-To: <364378.patch.db44e254e11a@nixpkgs.nixlore.dev>
References: <364378@nixpkgs.nixlore.dev> <364378.patch.db44e254e11a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364378#discussion_r1884694582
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

Is this limiting the running to explicit `nvimRequireChecks` in overrides?
