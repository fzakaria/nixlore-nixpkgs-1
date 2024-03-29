From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: add __structuredAttrs support to setup hooks
Date: Fri, 29 Mar 2024 13:57:16 +0000
Message-ID: <299622.rc1544546558@nixpkgs.nixlore.dev>
In-Reply-To: <299622.rc1543829526@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev> <299622.rc1543829526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622#discussion_r1544546558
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

> This is meant to prepend the flag to `cmakeFlagsArray`

Hum, understood.

> Nevertheless, it's surely awkward to have to repeat `'${cmakeFlagsArray[@]}"` so many times.

I have not linted my own code :(
Anyway my question was answered. TKS!
