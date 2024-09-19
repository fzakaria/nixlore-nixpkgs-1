From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Thu, 19 Sep 2024 17:52:40 +0000
Message-ID: <323161.rc1767353884@nixpkgs.nixlore.dev>
In-Reply-To: <323161.patch.4cba6c3a5b56@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.patch.4cba6c3a5b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1767353884
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -146,14 +146,16 @@ in stdenv.mkDerivation (finalAttrs: {
>      # Since fastCross only builds std, it doesn't make sense (and
>      # doesn't work) to build a linker.
>      "--disable-llvm-bitcode-linker"
> -  ] ++ optionals (stdenv.isLinux && !stdenv.targetPlatform.isRedox) [
> +  ] ++ optionals (stdenv.isLinux && !stdenv.targetPlatform.isRedox && !stdenv.targetPlatform.isWasi) [

Can be dropped after https://github.com/NixOS/nixpkgs/pull/343059
