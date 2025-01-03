From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace darwin.apple_sdk_11_0.stdenv with stdenv on darwin
Date: Fri, 03 Jan 2025 17:45:49 +0000
Message-ID: <370661.rc1902021291@nixpkgs.nixlore.dev>
In-Reply-To: <370661.rc1901971217@nixpkgs.nixlore.dev>
References: <370661@nixpkgs.nixlore.dev> <370661.rc1901971217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370661#discussion_r1902021291
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7750,7 +7744,7 @@ with pkgs;
>      inherit (darwin.apple_sdk_11_0.frameworks) CoreFoundation CoreServices Foundation IOKit;
>      buildJdk = jdk21_headless;
>      runJdk = jdk21_headless;
> -    stdenv = if stdenv.hostPlatform.isDarwin then darwin.apple_sdk_11_0.stdenv
> +    stdenv = if stdenv.hostPlatform.isDarwin then stdenv
>        else if stdenv.cc.isClang then llvmPackages.stdenv
>        else stdenv;

I'll do it in #370672. Currently, all Bazel versions fail to build on darwin, I guess some Clang overrides will be needed: https://hydra.nixos.org/eval/1810825?filter=bazel&compare=1810818&full=#tabs-still-fail
