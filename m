From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Mon, 08 Jul 2024 11:49:38 +0000
Message-ID: <323161.rc1668483390@nixpkgs.nixlore.dev>
In-Reply-To: <323161.rc1665311077@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev> <323161.rc1665311077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#discussion_r1668483390
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -353,6 +353,7 @@ rec {
>  
>    wasi32 = {
>      config = "wasm32-unknown-wasi";
> +    rustc.config = "wasm32-wasi";

That's only available from Rust 1.78, nixpkgs is still on 1.77. Btw, wasm32-wasi will go away January 2025. [cf this timeline](https://blog.rust-lang.org/2024/04/09/updates-to-rusts-wasi-targets.html#timeline)

(The fact that p1-threads and p2 will also exist is a different kind of headache that I would not like to solve in this PR.)
