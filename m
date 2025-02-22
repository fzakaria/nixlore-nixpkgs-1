From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: fix splicing for rust hooks
Date: Sat, 22 Feb 2025 18:44:51 +0000
Message-ID: <369424.rc1966578402@nixpkgs.nixlore.dev>
In-Reply-To: <369424.patch.db4cf6cb1dd0@nixpkgs.nixlore.dev>
References: <369424@nixpkgs.nixlore.dev> <369424.patch.db4cf6cb1dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369424#discussion_r1966578402
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
> @@ -17,59 +18,64 @@
> [...]
>  
> -rec {
> -  fetchCargoTarball = buildPackages.callPackage ../../../build-support/rust/fetch-cargo-tarball {
> -    git = buildPackages.gitMinimal;
> -    inherit cargo;
> -  };
> +(makeScopeWithSplicing' {
> +  otherSplices = generateSplicesForMkScope "rustPlatform";

This locks down `makeRustPlatform` so it can only be used as `pkgs.rustPlatform`.

If you define your own custom platform with `makeRustPlatform`, then hooks from other splices will point to hooks defined in `pkgs<host><target>.rustPlatform` (not your custom platform) which is incorrect.
