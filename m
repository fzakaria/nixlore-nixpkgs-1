From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Thu, 20 Mar 2025 11:02:01 +0000
Message-ID: <385706.rc2005341143@nixpkgs.nixlore.dev>
In-Reply-To: <385706.patch.3b56cf6ff829@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev> <385706.patch.3b56cf6ff829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#discussion_r2005341143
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

Might be nicer to have this on multiple lines too so it matches?
