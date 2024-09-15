From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmic{,-qt}: enable OpenCV, OpenMP (Clang) and X11
Date: Sun, 15 Sep 2024 07:53:49 +0000
Message-ID: <340855.rc1759988519@nixpkgs.nixlore.dev>
In-Reply-To: <340855.rc1751015176@nixpkgs.nixlore.dev>
References: <340855@nixpkgs.nixlore.dev> <340855.rc1751015176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340855#discussion_r1759988519
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmic/package.nix b/pkgs/by-name/gm/gmic/package.nix
> @@ -55,18 +58,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    llvmPackages.openmp
>    ];
>  
>    cmakeFlags = [
>      (lib.cmakeBool "BUILD_LIB_STATIC" false)
>      (lib.cmakeBool "ENABLE_CURL" false)
>      (lib.cmakeBool "ENABLE_DYNAMIC_LINKING" true)
> +    (lib.cmakeBool "ENABLE_OPENCV" true)

It enables certain video features and is required to work with cameras. I assumed it makes sense, as we already had `opencv` in `buildInputs`.
