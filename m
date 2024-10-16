From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] komac: format, refactor and add version check hook
Date: Wed, 16 Oct 2024 01:54:41 +0000
Message-ID: <348876.rc1802224804@nixpkgs.nixlore.dev>
In-Reply-To: <348876.patch.d1893e8cde1c@nixpkgs.nixlore.dev>
References: <348876@nixpkgs.nixlore.dev> <348876.patch.d1893e8cde1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348876#discussion_r1802224804
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -29,34 +32,47 @@ rustPlatform.buildRustPackage {
> [...]
>      OPENSSL_NO_VENDOR = true;
>      YRX_REGENERATE_MODULES_RS = "no";
>      ZSTD_SYS_USE_PKG_CONFIG = true;
>    };
>  
> -  passthru.tests.version = testers.testVersion {
> -    inherit version;
> +  doInstallCheck = true;

 I expected this to be set by default for all packages, even through the documentation only describes `buildPythonPackage` and `buildPythonApplication`.

https://github.com/NixOS/nixpkgs/blob/538f39e5cf36264df0668c96f9067c8ee99db13b/doc/hooks/versionCheckHook.section.md?plain=1#L25

Will avoiding default be better for this value?

https://github.com/NixOS/nixpkgs/blob/538f39e5cf36264df0668c96f9067c8ee99db13b/pkgs/stdenv/generic/make-derivation.nix#L199-L205
https://github.com/NixOS/nixpkgs/blob/538f39e5cf36264df0668c96f9067c8ee99db13b/pkgs/top-level/config.nix#L53-L55
https://github.com/NixOS/nixpkgs/blob/538f39e5cf36264df0668c96f9067c8ee99db13b/pkgs/build-support/rust/build-rust-package/default.nix#L98
https://github.com/NixOS/nixpkgs/blob/538f39e5cf36264df0668c96f9067c8ee99db13b/pkgs/development/compilers/rust/make-rust-platform.nix#L21
