From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutabaga_gfx: fix building with llvm
Date: Sun, 26 Jan 2025 14:43:52 +0000
Message-ID: <376889.rc1929791739@nixpkgs.nixlore.dev>
In-Reply-To: <376889.rc1929705515@nixpkgs.nixlore.dev>
References: <376889@nixpkgs.nixlore.dev> <376889.rc1929705515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376889#discussion_r1929791739
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rutabaga_gfx/package.nix b/pkgs/by-name/ru/rutabaga_gfx/package.nix
> @@ -42,6 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
>      ./darwin-install.patch
>    ];
>  
> +  postPatch = lib.optionalString stdenv.hostPlatform.useLLVM ''
> +    substituteInPlace rutabaga_gfx/build.rs \
> +      --replace-fail "cargo:rustc-link-lib=dylib=stdc++" "cargo:rustc-link-lib=dylib=c++"

https://chromium.googlesource.com/crosvm/crosvm/+/refs/heads/main/CONTRIBUTING.md
