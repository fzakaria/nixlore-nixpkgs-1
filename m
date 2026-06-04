From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: use makeScopeWithSplicing
Date: Thu, 04 Jun 2026 19:41:40 +0000
Message-ID: <265524.rc3358441266@nixpkgs.nixlore.dev>
In-Reply-To: <265524.patch.6e2e32556e01@nixpkgs.nixlore.dev>
References: <265524@nixpkgs.nixlore.dev> <265524.patch.6e2e32556e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265524#discussion_r3358441266
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
> @@ -5,17 +5,27 @@
> [...]
> -
>  let
> -  callPackage = self.callPackage;
> +  pkgs = __splicedPackages;
> +  # qt6 set should not be pre-spliced to prevent spliced packages being a part of an unspliced set
> +  # 'pkgsCross.aarch64-multiplatform.pkgsBuildTarget.targetPackages.qt6Packages.qtbase' should not have a `__spliced` but if qt6 is pre-spliced then it will have one.
> +  # pkgsBuildHost == pkgs
> +  qt6 = pkgsBuildHost.qt6;

I have a question @Artturin : how come this workaround is not needed for `qt6Packages` in `pkgs/kde/default.nix`?
