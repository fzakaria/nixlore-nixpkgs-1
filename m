From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Fri, 21 Mar 2025 10:23:13 +0000
Message-ID: <385706.rc2007282545@nixpkgs.nixlore.dev>
In-Reply-To: <385706.rc2005341143@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev> <385706.rc2005341143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#discussion_r2007282545
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -1219,6 +1220,14 @@ let
>            # Use clang due to "gnu::naked" not working on aarch64.
>            # Issue: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=77882
>            stdenv = overrideCC stdenv buildLlvmTools.clangNoLibcNoRt;
> +
> +          cmake =
> +            if stdenv.targetPlatform.libc == "llvm" then buildPackages.cmakeMinimal else buildPackages.cmake;

Ah didn't realise this file was formatted. No problem then.
