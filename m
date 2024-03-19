From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Tue, 19 Mar 2024 22:04:30 +0000
Message-ID: <287846.rc1531173834@nixpkgs.nixlore.dev>
In-Reply-To: <287846.patch.2bddd186393e@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev> <287846.patch.2bddd186393e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#discussion_r1531173834
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/base.nix b/pkgs/development/rocm-modules/6/llvm/base.nix
> @@ -0,0 +1,175 @@
> [...]
> +
> +let stdenv' = stdenv; in
> +let stdenv =
> +      if stdenv'.cc.cc.isGNU or false && lib.versionAtLeast stdenv'.cc.cc.version "13.0"
> +      then gcc12Stdenv
> +      else stdenv';
> +in
> +

Should this still be here? Doesn't rocm-llvm 6 build with gcc 13?
