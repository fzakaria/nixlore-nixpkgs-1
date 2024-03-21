From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Thu, 21 Mar 2024 23:57:15 +0000
Message-ID: <287846.rc1534864394@nixpkgs.nixlore.dev>
In-Reply-To: <287846.rc1534791669@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev> <287846.rc1534791669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#discussion_r1534864394
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +    "-DCMAKE_INSTALL_BINDIR=bin"
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +  ];
> +
> +  patches = [
> +    ./add-missing-operators.patch
> +    ./static-functions.patch

They were introduced with https://github.com/NixOS/nixpkgs/pull/286720

That PR says they were altered to work with ROCm 5.7, because they were originally for ROCm 6.0 and thats why `fetchpatch` is not used.
I will add a commit that switches to using `fetchpatch`, since that should work with ROCm 6.0.
