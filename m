From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Tue, 20 Aug 2024 14:58:02 +0000
Message-ID: <335682.rc1723471349@nixpkgs.nixlore.dev>
In-Reply-To: <335682.rc1722234881@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev> <335682.rc1722234881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#discussion_r1723471349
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
> +    prependToVar cmakeDefaultFlags "-DCMAKE_CXX_COMPILER=$CXX"
> +    prependToVar cmakeDefaultFlags "-DCMAKE_C_COMPILER=$CC"
> +    prependToVar cmakeDefaultFlags "-DCMAKE_AR=$(command -v $AR)"
> +    prependToVar cmakeDefaultFlags "-DCMAKE_RANLIB=$(command -v $RANLIB)"
> +    prependToVar cmakeDefaultFlags "-DCMAKE_STRIP=$(command -v $STRIP)"

Addressed.
