From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: Use FreeBSD headers during noLibc build
Date: Mon, 19 Aug 2024 01:31:27 +0000
Message-ID: <335703.rc1721119930@nixpkgs.nixlore.dev>
In-Reply-To: <335703.patch.d45b39bb89c0@nixpkgs.nixlore.dev>
References: <335703@nixpkgs.nixlore.dev> <335703.patch.d45b39bb89c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335703#discussion_r1721119930
X-GitHub-Login: RossComputerGuy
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

Parentheses aren't required here.
