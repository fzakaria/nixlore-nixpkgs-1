From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] just: fix cross-compilation
Date: Thu, 24 Oct 2024 21:45:35 +0000
Message-ID: <351032.rc1815727634@nixpkgs.nixlore.dev>
In-Reply-To: <351032.patch.e9126cb74bd9@nixpkgs.nixlore.dev>
References: <351032@nixpkgs.nixlore.dev> <351032.patch.e9126cb74bd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351032#discussion_r1815727634
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/just/package.nix b/pkgs/by-name/ju/just/package.nix
> @@ -87,16 +68,41 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      doc = buildPackages.rustPlatform.buildRustPackage {
> +        inherit
> +          pname
> +          version
> +          src
> +          cargoHash
> +          ;
> +        nativeBuildInputs = [ buildPackages.mdbook ];

Given this is a build dependency for a build dependency, it should come from pkgsBuildBuild. (But also if you just use "mdbook" splicing should do the right thing.)
