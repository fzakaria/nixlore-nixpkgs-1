From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Sun, 16 Jun 2024 15:01:27 +0000
Message-ID: <319153.rc1641897926@nixpkgs.nixlore.dev>
In-Reply-To: <319153.rc1641883815@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev> <319153.rc1641883815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#discussion_r1641897926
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

Well that's the thing — Emscripten is likely to be a different cross target (https://github.com/NixOS/nixpkgs/pull/217428), so that wouldn't really be at all aligned with how pkgsCross expects the world to work.  It's not really designed for building for more than one target at the same time, so where we can do that in another way (e.g. by making one Rust toolchain able to build both native and Rust code, for packages like polkadot or lldap) that lets us avoid those limitations of pkgsCross.
