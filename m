From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Wed, 21 Aug 2024 19:06:27 +0000
Message-ID: <335682.rc1725612556@nixpkgs.nixlore.dev>
In-Reply-To: <335682.rc1725529600@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev> <335682.rc1725529600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#discussion_r1725612556
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -47,21 +27,21 @@ cmakeConfigurePhase() {
> [...]
> -    prependToVar cmakeFlags "-DCMAKE_AR=$(command -v $AR)"
> -    prependToVar cmakeFlags "-DCMAKE_RANLIB=$(command -v $RANLIB)"
> -    prependToVar cmakeFlags "-DCMAKE_STRIP=$(command -v $STRIP)"
> +    cmakeDefaultFlags+=("-DCMAKE_CXX_COMPILER=$CXX")
> +    cmakeDefaultFlags+=("-DCMAKE_C_COMPILER=$CC")
> +    cmakeDefaultFlags+=("-DCMAKE_AR=$(command -v $AR)")
> +    cmakeDefaultFlags+=("-DCMAKE_RANLIB=$(command -v $RANLIB)")
> +    cmakeDefaultFlags+=("-DCMAKE_STRIP=$(command -v $STRIP)")

> Why `cmakeDefaultFlags+=(` on every line and not the style that I proposed earlier?

Thank you for reminding me. It slips off my radar.
