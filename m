From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace darwin.apple_sdk_11_0.stdenv with stdenv on darwin
Date: Fri, 03 Jan 2025 16:57:30 +0000
Message-ID: <370661.rc1901981754@nixpkgs.nixlore.dev>
In-Reply-To: <370661.rc1901971217@nixpkgs.nixlore.dev>
References: <370661@nixpkgs.nixlore.dev> <370661.rc1901971217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370661#discussion_r1901981754
X-GitHub-Login: emilazy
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

Tracked it down to f863703dd2966. This is doing nothing useful and can just be dropped.
