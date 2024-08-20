From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: Use FreeBSD headers during noLibc build
Date: Tue, 20 Aug 2024 04:04:02 +0000
Message-ID: <335703.rc1722656654@nixpkgs.nixlore.dev>
In-Reply-To: <335703.rc1721119930@nixpkgs.nixlore.dev>
References: <335703@nixpkgs.nixlore.dev> <335703.rc1721119930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335703#discussion_r1722656654
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -67,7 +68,8 @@ stdenv.mkDerivation ({
>      ++ [ python3 libllvm.dev ]
>      ++ lib.optional stdenv.isDarwin xcbuild.xcrun;
>    buildInputs =
> -    lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders;
> +    (lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isRiscV) linuxHeaders)

Removed
