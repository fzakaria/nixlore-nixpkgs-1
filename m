From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libsForQt5:_fix_using_`pkgsCross.aarch64-multip?= =?utf-8?q?latform.pkgsBuildTarge=E2=80=A6?=
Date: Tue, 14 Nov 2023 18:38:21 +0000
Message-ID: <267323.rc1393073243@nixpkgs.nixlore.dev>
In-Reply-To: <267323.patch.7798b77c0941@nixpkgs.nixlore.dev>
References: <267323@nixpkgs.nixlore.dev> <267323.patch.7798b77c0941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267323#discussion_r1393073243
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -10,11 +10,15 @@
> [...]
>  
>  let
>    pkgs = __splicedPackages;
> -  qt5 = __splicedPackages.qt5;
> +  # qt5 set should not be pre-spliced to prevent spliced packages being a part of an unspliced set
> +  # 'pkgsCross.aarch64-multiplatform.pkgsBuildTarget.targetPackages.libsForQt5.qtbase' should not have a `__spliced` but if qt5 is pre-spliced then it will have one.
> +  # pkgsBuildHost == pkgs
> +  qt5 = pkgsBuildHost.qt5;

Used pkgsBuildHost here while i should have used pkgsHostTarget
