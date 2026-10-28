From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6: use makeScopeWithSplicing
Date: Wed, 28 Oct 2026 13:25:15 +0000
Message-ID: <265524.rc4401093492@nixpkgs.nixlore.dev>
In-Reply-To: <265524.rc3358441266@nixpkgs.nixlore.dev>
References: <265524@nixpkgs.nixlore.dev> <265524.rc3358441266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265524#discussion_r4401093492
X-GitHub-Login: Artturin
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

> I have a question @Artturin : how come this workaround is not needed for `qt6Packages` in `pkgs/kde/default.nix`?

2023 was a long time so I don't remember :/ but it should have been something to do with eval so as long as it evals fine without it then it should be ok to remove it, additionally it might have something to do with hygiene because sometimes people explicitly want something without __spliced
