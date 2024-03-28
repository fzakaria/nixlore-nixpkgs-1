From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Thu, 28 Mar 2024 23:12:41 +0000
Message-ID: <299622.rc1543829526@nixpkgs.nixlore.dev>
In-Reply-To: <299622.patch.0a73d3d5a7ec@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev> <299622.patch.0a73d3d5a7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#discussion_r1543829526
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -45,21 +56,21 @@ cmakeConfigurePhase() {
> [...]
>      # strip. Otherwise they are taken to be relative to the source root of the
>      # package being built.
> -    cmakeFlags="-DCMAKE_CXX_COMPILER=$CXX $cmakeFlags"
> -    cmakeFlags="-DCMAKE_C_COMPILER=$CC $cmakeFlags"
> -    cmakeFlags="-DCMAKE_AR=$(command -v $AR) $cmakeFlags"
> -    cmakeFlags="-DCMAKE_RANLIB=$(command -v $RANLIB) $cmakeFlags"
> -    cmakeFlags="-DCMAKE_STRIP=$(command -v $STRIP) $cmakeFlags"
> +    cmakeFlagsArray=("-DCMAKE_CXX_COMPILER=$CXX" "${cmakeFlagsArray[@]}")

Shouldn't this be 
```suggestion
    cmakeFlagsArray+=("-DCMAKE_CXX_COMPILER=$CXX" "${cmakeFlagsArray[@]}")
```
?
