From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Tue, 24 Sep 2024 02:28:17 +0000
Message-ID: <323161.rc1772476507@nixpkgs.nixlore.dev>
In-Reply-To: <323161.rc1767353884@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.rc1767353884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1772476507
X-GitHub-Login: jcaesar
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

Thank you for letting me know, but I'm a bit at a loss with the changes to `rust/lib/default.nix`. (I have an idea, but it'll require mass rebuilds. :/)
