From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Thu, 04 Jul 2024 08:09:10 +0000
Message-ID: <323161.rc1665311077@nixpkgs.nixlore.dev>
In-Reply-To: <323161.patch.b6e6f6f16e9c@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.patch.b6e6f6f16e9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1665311077
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -353,6 +353,7 @@ rec {
>  
>    wasi32 = {
>      config = "wasm32-unknown-wasi";
> +    rustc.config = "wasm32-wasi";

The Rust documentation says "undergoing a [rename to wasm32-wasip1](https://github.com/rust-lang/compiler-team/issues/607)".  Should we use the new name?  Also, should we use the threads variant?
