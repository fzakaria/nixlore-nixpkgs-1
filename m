From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] BuildRustCrate: proc macros must be built for build's platform
Date: Mon, 17 Jun 2024 14:45:08 +0000
Message-ID: <317755.rc1642936087@nixpkgs.nixlore.dev>
In-Reply-To: <317755.rc1641114295@nixpkgs.nixlore.dev>
References: <317755@nixpkgs.nixlore.dev> <317755.rc1641114295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317755#discussion_r1642936087
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
> @@ -46,10 +46,21 @@ let
> [...]
> +            then stdenv.buildPlatform.extensions.sharedLibrary
> +            else stdenv.hostPlatform.extensions.sharedLibrary;
> +
>            filename =
>              if lib.any (x: x == "lib" || x == "rlib") dep.crateType
>              then "${dep.metadata}.rlib"
> -            else "${dep.metadata}${stdenv.hostPlatform.extensions.sharedLibrary}";
> +            else "${dep.metadata}${sharedLibraryExtension}";

@flokli and I just encountered the same issue when building Darwin -> wasm32
