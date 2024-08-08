From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] openmpi & pmix: fix build & evaluation on Darwin
Date: Thu, 08 Aug 2024 14:12:57 +0000
Message-ID: <333016.rc1709602937@nixpkgs.nixlore.dev>
In-Reply-To: <333016.patch.511be509f295@nixpkgs.nixlore.dev>
References: <333016@nixpkgs.nixlore.dev> <333016.patch.511be509f295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333016#discussion_r1709602937
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix
> @@ -80,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
>      moveToOutput "bin/pmixcc" "''${!outputDev}"
>      moveToOutput "share/pmix/pmixcc-wrapper-data.txt" "''${!outputDev}"
>  
> +  '' + lib.optionalString (lib.elem "dev" finalAttrs.outputs) ''

This is a mistake :) It should be conditioned on `stdenv.isLinux`, similarly to how it was done in `openmpi`... It won't change evaluation though.
