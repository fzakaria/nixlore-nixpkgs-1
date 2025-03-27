From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: when building with js backend, output jsexe directory alongside executable
Date: Thu, 27 Mar 2025 15:38:50 +0000
Message-ID: <383528.rc2016967179@nixpkgs.nixlore.dev>
In-Reply-To: <383528.rc1994548601@nixpkgs.nixlore.dev>
References: <383528@nixpkgs.nixlore.dev> <383528.rc1994548601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383528#discussion_r2016967179
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -694,6 +713,15 @@ stdenv.mkDerivation ({
>      mkdir -p "$installIntermediatesDir"
>      cp -r dist/build "$installIntermediatesDir"
>      runHook postInstallIntermediates
> +
> +    ${optionalString jsexe.shouldSymlink ''
> +      if [ -d ${binDir} ]; then

Managed to get rid of this after all
