From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Thu, 24 Apr 2025 07:37:30 +0000
Message-ID: <375330.rc2057749584@nixpkgs.nixlore.dev>
In-Reply-To: <375330.patch.fc0828327a46@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev> <375330.patch.fc0828327a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#discussion_r2057749584
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -577,9 +592,18 @@ let
>              if stdenv.targetPlatform.libc == "llvm" then buildPackages.cmakeMinimal else buildPackages.cmake;
>            python3 =
>              if stdenv.targetPlatform.libc == "llvm" then
> -              buildPackages.python3Minimal
> +              # Prevent infinite-recursion within openssl
> +              buildPackages.python3Minimal.override { openssl = null; }

I was initially concerned by this, but this is fine, i.e. this is the intended way to invoke the python expression for building python without openssl for bootstrapping purposes.
