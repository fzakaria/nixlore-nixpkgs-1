From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: fix GHC 9.12 on android
Date: Thu, 05 Jun 2025 19:36:41 +0000
Message-ID: <414317.rc2130038594@nixpkgs.nixlore.dev>
In-Reply-To: <414317.patch.a7beb46aa788@nixpkgs.nixlore.dev>
References: <414317@nixpkgs.nixlore.dev> <414317.patch.a7beb46aa788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414317#discussion_r2130038594
X-GitHub-Login: alexfmpe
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

Could not find an issue in ghc repo.
I can't tell whether this is a GHC issue in that it shouldn't assume these exist, an issue in whatever is providing ELF symbols for aarch64-android-prebuilt, or something else altogether.
cc @angerman @doyougnu
