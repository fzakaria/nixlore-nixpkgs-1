From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Enable profiler on more platforms
Date: Sun, 26 May 2024 13:16:06 +0000
Message-ID: <314832.rc1615200181@nixpkgs.nixlore.dev>
In-Reply-To: <314832.patch.07695c01e895@nixpkgs.nixlore.dev>
References: <314832@nixpkgs.nixlore.dev> <314832.patch.07695c01e895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314832#discussion_r1615200181
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -139,7 +139,7 @@ in stdenv.mkDerivation (finalAttrs: {
>      "${setBuild}.llvm-config=${llvmSharedForBuild.dev}/bin/llvm-config"
>      "${setHost}.llvm-config=${llvmSharedForHost.dev}/bin/llvm-config"
>      "${setTarget}.llvm-config=${llvmSharedForTarget.dev}/bin/llvm-config"
> -  ] ++ optionals (stdenv.isLinux && !stdenv.targetPlatform.isRedox) [
> +  ] ++ optionals (stdenv.targetPlatform.isLinux || stdenv.targetPlatform.isDarwin || stdenv.targetPlatform.isAndroid || stdenv.targetPlatform.isFreeBSD || (stdenv.targetPlatform.isWindows && !stdenv.targetPlatform.isMinGW)) [

These links in your commit message are great — but maybe they should be in a comment so they can easily be checked and updated?
