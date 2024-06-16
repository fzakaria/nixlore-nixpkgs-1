From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Sun, 16 Jun 2024 14:48:16 +0000
Message-ID: <319153.rc1641886767@nixpkgs.nixlore.dev>
In-Reply-To: <319153.rc1641883815@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev> <319153.rc1641883815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#discussion_r1641886767
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -356,6 +356,12 @@ rec {
>      useLLVM = true;
>    };
>  
> +  wasm32-unknown-none = {
> +    config = "wasm32-unknown-none-unknown";
> +    rust.rustcTarget = "wasm32-unknown-unknown";
> +    useLLVM = true;
> +  };

Where did the triple come from then?

Anyway, if it's Rust-only, I'm wondering whether pkgsCross is the right mechanism.  We can already handle (buildRustPackage) packages containing wasm32-unknown-unknown builds (and we can't use pkgsCross for those, because they contain a mix of wasm and native code).  There's no standard library to build, nor (if it's only Rust) are there likely to be packaged libraries to link against.  So why not just let buildRustCrate take a target parameter (if it doesn't already)?  That would also be useful for other custom targets, as well as the -none ones.

@Ericson2314 wdyt?
