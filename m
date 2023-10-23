From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 1.1.0 -> 1.2.0
Date: Mon, 23 Oct 2023 13:40:41 +0000
Message-ID: <262774.rc1368694010@nixpkgs.nixlore.dev>
In-Reply-To: <262774.rc1367939893@nixpkgs.nixlore.dev>
References: <262774@nixpkgs.nixlore.dev> <262774.rc1367939893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262774#discussion_r1368694010
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -61,9 +61,7 @@ rustPlatform.buildRustPackage rec {
>      rustc-wasm32.llvmPackages.lld
>    ];
>  
> -  buildInputs = [
> -    rust-jemalloc-sys-unprefixed

Sorry, what I said above was wrong. jemalloc is used by default on linux, and disabled on other platforms unless explicitly enabled with the `jemalloc-allocator` feature flag. I don't think this should be a top-level option because the reason we don't enable it on other platforms is that isn't that well supported.

I updated the PR to include the `rust-jemalloc-sys-unprefixed` dependency as before but only on Linux.
