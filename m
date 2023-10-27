From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] catboost: adding option to build R library
Date: Fri, 27 Oct 2023 15:01:39 +0000
Message-ID: <261410.rc1374705485@nixpkgs.nixlore.dev>
In-Reply-To: <261410.rc1366419396@nixpkgs.nixlore.dev>
References: <261410@nixpkgs.nixlore.dev> <261410.rc1366419396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261410#discussion_r1374705485
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -79,24 +97,45 @@ stdenv.mkDerivation (finalAttrs: {
>    cmakeFlags = [
>      "-DCMAKE_BINARY_DIR=$out"
>      "-DCMAKE_POSITION_INDEPENDENT_CODE=on"
> -    "-DCATBOOST_COMPONENTS=app;libs${lib.optionalString pythonSupport ";python-package"}"
> +    "-DCATBOOST_COMPONENTS=app;libs${lib.optionalString pythonSupport ";python-package"}${lib.optionalString rLibrary ";R-package"}"
>    ] ++ lib.optionals cudaSupport [
> -    "-DHAVE_CUDA=on"
> +    "-DHAVE_CUDA=yes"

There is no particular reason for on/off, just personal preference. (I really wanted to use uppercase, but for some reason, it's lowercase.)
