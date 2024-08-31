From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Sat, 31 Aug 2024 09:25:43 +0000
Message-ID: <338010.rc1739645933@nixpkgs.nixlore.dev>
In-Reply-To: <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1739645933
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -38,30 +56,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    runHook preBuild
> +  ];
>  
> -    emacs --batch -L . -f batch-byte-compile cask.el cask-cli.el
> -
> -    runHook postBuild
> -  '';
> +  doCheck = true;

If you check the log, you will find that test is not actually run.  There are two causes:
1. elisp builders do not work well with the default `checkPahse` of `stdenv`
2. there seems to be issues between the default stdenv checkPhase and cask `Makefile`, meaning test is not run even before this PR.

https://hydra.nixos.org/build/269572907

> Running phase: checkPhase
> no Makefile or custom checkPhase, doing nothing


I will make a PR to fix the first cause.

A workaround for the second cause is to set `checkTarget = "test"`.  However, the test fails.  But that is a separate issue.
