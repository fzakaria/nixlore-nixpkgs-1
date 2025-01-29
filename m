From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutabaga_gfx: fix building with llvm
Date: Wed, 29 Jan 2025 03:21:15 +0000
Message-ID: <376889.rc1933201869@nixpkgs.nixlore.dev>
In-Reply-To: <376889.rc1929705515@nixpkgs.nixlore.dev>
References: <376889@nixpkgs.nixlore.dev> <376889.rc1929705515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376889#discussion_r1933201869
X-GitHub-Login: RossComputerGuy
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

I didn't find an issue relating to this so I opened one (https://issuetracker.google.com/issues/392934337) until I have the time to figure out and work on a proper patch.
