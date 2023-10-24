From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 1.1.0 -> 1.2.0
Date: Tue, 24 Oct 2023 08:12:43 +0000
Message-ID: <262774.rc1369780110@nixpkgs.nixlore.dev>
In-Reply-To: <262774.rc1367939893@nixpkgs.nixlore.dev>
References: <262774@nixpkgs.nixlore.dev> <262774.rc1367939893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262774#discussion_r1369780110
X-GitHub-Login: asymmetric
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

OK, and should there be some mention of why it uses the `-unprefixed` version? Or not necessary?

I can't tell from [the README](https://github.com/tikv/jemallocator/blob/417d62bc976aec34ec729bd391cb66f837bd0eb8/jemalloc-sys/README.md?plain=1#L72) if prefixing is enabled by default, but it doesn't seem to be explicitly enabled in the polkadot crate.
