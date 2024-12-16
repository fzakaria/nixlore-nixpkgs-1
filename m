From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: add neovimRequireCheckHook only when needed
Date: Mon, 16 Dec 2024 22:36:31 +0000
Message-ID: <364378.rc1887667200@nixpkgs.nixlore.dev>
In-Reply-To: <364378.rc1884694582@nixpkgs.nixlore.dev>
References: <364378@nixpkgs.nixlore.dev> <364378.rc1884694582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364378#discussion_r1887667200
X-GitHub-Login: teto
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

I haven't looked at #352277 so without the hook it wouldn't work ? my change made a lot of sense before realizing most of it was already available in staging. Looks like this PR is not needed after all, worse it degrades the automatic checks ?
