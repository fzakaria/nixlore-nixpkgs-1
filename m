From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Wed, 12 Mar 2025 12:13:07 +0000
Message-ID: <389036.rc1991360911@nixpkgs.nixlore.dev>
In-Reply-To: <389036.patch.2e4add7d1862@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev> <389036.patch.2e4add7d1862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#discussion_r1991360911
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -147,122 +146,42 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # default compilers should be indentical to the
> +    # compilers at build time
> +    moveToOutput "share/openmpi/*-wrapper-data.txt" "''${!outputDev}"
> +    find "''${!outputDev}/share/openmpi" -type f -name "*-wrapper-data.txt" -print0 \
> +      | xargs -0 sed -i \
> +      -e "s,compiler=$CC,compiler=${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}$CC," \
> +      -e "s,compiler=$CXX,compiler=${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}$CXX," \
> +      -e "s,compiler=$FC,compiler=${targetPackages.gfortran}/bin/${targetPackages.gfortran.targetPrefix}$FC,"

I very much dislike these `sed` commands - you have no indication if they actually do something or not, and their syntax is too complicated for our task, since we don't need any regular expressions benefits. I specifically switched from this to the seemingly complicated Nix expression based substitution in [`36494fe` (#327438)](https://github.com/NixOS/nixpkgs/pull/327438/commits/36494fe30f07f33c3d456e0e0c546ca13a6c6306) .
