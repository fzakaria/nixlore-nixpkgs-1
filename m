From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: fix splicing for rust hooks
Date: Sun, 23 Feb 2025 08:38:14 +0000
Message-ID: <369424.rc1966710889@nixpkgs.nixlore.dev>
In-Reply-To: <369424.rc1966578402@nixpkgs.nixlore.dev>
References: <369424@nixpkgs.nixlore.dev> <369424.rc1966578402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369424#discussion_r1966710889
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

I think the correct thing to do here would be either:
a) Allow the caller of `makeRustPlatform` to define `otherSplices`
b) Build all `otherSplices` manually (`selfBuildBuild = lib.makeScope pkgsBuildBuild.newScope f`, ...)
