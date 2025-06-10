From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: fix GHC 9.12 on android
Date: Tue, 10 Jun 2025 23:53:47 +0000
Message-ID: <414317.rc2138936146@nixpkgs.nixlore.dev>
In-Reply-To: <414317.rc2130038594@nixpkgs.nixlore.dev>
References: <414317@nixpkgs.nixlore.dev> <414317.rc2130038594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414317#discussion_r2138936146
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

That's... the patch I'm applying here ?
I was asking whether it should be a GHC patch or there's something wrong with includes on android
