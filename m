From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: fix GHC 9.12 on android
Date: Fri, 06 Jun 2025 14:43:06 +0000
Message-ID: <414317.rc2132331448@nixpkgs.nixlore.dev>
In-Reply-To: <414317.rc2130038594@nixpkgs.nixlore.dev>
References: <414317@nixpkgs.nixlore.dev> <414317.rc2130038594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414317#discussion_r2132331448
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -291,6 +291,11 @@
>            url = "https://gitlab.haskell.org/ghc/ghc/-/commit/39bb6e583d64738db51441a556d499aa93a4fc4a.patch";
>            sha256 = "0w5fx413z924bi2irsy1l4xapxxhrq158b5gn6jzrbsmhvmpirs0";
>          })
> +      ]
> +
> +      # Missing ELF symbols
> +      ++ lib.optionals stdenv.targetPlatform.isAndroid [
> +        ./ghc-define-undefined-elf-st-visibility.patch

Deferring this to @angerman, these symbols need to be defined in the rts:
- see: https://github.com/input-output-hk/haskell.nix/blob/9e552b1dd53c420f26eeb647cd373e015eba0016/overlays/patches/ghc/ghc-define-undefined-elf-st-visibility.patch#L4
- and https://github.com/input-output-hk/haskell.nix/blob/9e552b1dd53c420f26eeb647cd373e015eba0016/overlays/bootstrap.nix#L245
