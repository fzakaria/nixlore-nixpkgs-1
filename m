From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 1.1.0 -> 1.2.0
Date: Mon, 23 Oct 2023 16:31:55 +0000
Message-ID: <262774.rc1368954125@nixpkgs.nixlore.dev>
In-Reply-To: <262774.rc1367939893@nixpkgs.nixlore.dev>
References: <262774@nixpkgs.nixlore.dev> <262774.rc1367939893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262774#discussion_r1368954125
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

```
❯ ldd /nix/store/mv9k5i0cmz41dz7qfsfvsq6zy58y4mhb-polkadot-1.2.0/bin/polkadot | grep -i jemalloc
	libjemalloc.so.2 => /nix/store/h2f8fvdjdh3wq2qq68134705j31sc2p0-jemalloc-5.3.0/lib/libjemalloc.so.2 (0x00007fd155400000)
```

Works as expected.
