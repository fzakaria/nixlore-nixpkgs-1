From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Thu, 24 Apr 2025 13:32:02 +0000
Message-ID: <375330.rc2058460986@nixpkgs.nixlore.dev>
In-Reply-To: <375330.rc2057749584@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev> <375330.rc2057749584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#discussion_r2058460986
X-GitHub-Login: RossComputerGuy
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

Yeah, I ran a build and it worked fine.
