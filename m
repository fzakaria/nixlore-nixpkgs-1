From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 1.9 -> 1.11
Date: Tue, 13 Feb 2024 23:02:27 +0000
Message-ID: <286273.c1942783144@nixpkgs.nixlore.dev>
In-Reply-To: <286273@nixpkgs.nixlore.dev>
References: <286273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286273#issuecomment-1942783144
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to figure something out with [crystal2nix](https://github.com/nix-community/crystal2nix). Crystal dependencies are a pain in the ass when packing through `shards.nix`. This is due to the fact that the state of the crystal project dependencies is not final at the time of unpacking. However, `crystal2nix` puts them in the  `/nix/store` and forbids them to change their state during the build of the project.
1) `shards.yml` file may contain post installation scripts;
2) crystal sources can have macros and write some data at the compilation time to the dependencies folder;
3) unpatched [gi-crystal](https://github.com/hugopl/gi-crystal), which had to be packaged in nix, generally generates bindings in its own folder and instantly breaks the build, because `/nix/store` is read-only.

Right now I have a [collision PR](https://github.com/NixOS/nixpkgs/pull/282286) hanging, but I have no idea how to solve encountered problems correctly, it seems impossible, since `blake3-cr` should compile the library, but it cannot do this while in the `/nix/store` for obvious reasons.

The `rtfm` package is broken due to the `gi-crystal` update. The `gi-crystal` version is explicitly registered in `shards.lock`, however, it is not possible to use an unpatched `gi-crystal` in `shards.nix`, since it will not be able to write bindings to `/nix/store`.
