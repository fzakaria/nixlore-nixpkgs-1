From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/33]_rocmPackages.*_5.7.1=E2=86=92_6.0.2?=
Date: Thu, 21 Mar 2024 13:39:00 +0000
Message-ID: <287846.rc1533930163@nixpkgs.nixlore.dev>
In-Reply-To: <287846.rc1531173834@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev> <287846.rc1531173834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846#discussion_r1533930163
X-GitHub-Login: mschwaig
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

It still does not build with GCC 13.
What fails to build without `gcc12Stdenv` is `rStdenv` and `runtimes` inside `llvm/default.nix`.

I was thinking about pushing a change to reduce the usages down to strictly those, but I have the feeling that better to not have more than one specific version of GCC involved there.
