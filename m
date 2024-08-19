From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] haskellPackages: update stackage and hackage
Date: Mon, 19 Aug 2024 19:44:46 +0000
Message-ID: <331380.c2297316824@nixpkgs.nixlore.dev>
In-Reply-To: <331380@nixpkgs.nixlore.dev>
References: <331380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331380#issuecomment-2297316824
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Anton-Latukha @sorki we have a build error with hnix-store on the branch. Can you maybe look into that or advise what the cause and the easiest fix might be? https://hydra.nixos.org/build/269662115/nixlog/1/tail

Looks like @sternenseemann already fixed the issue (I just noticed after removing some restrictions on `core`). I might still adjust it so the `-core` and `-remote` point to latest versions and the additional older ones are used for `hnix`. I have a WIP PR for `hnix` but it will take some time to finalize and get a release out (and it seems couple more changes to `hnix-store` would be nice along with a minor release).

The reason for `hnix-store-core 0.7` release was a fix for `cachix`. Same with `0.8` where NAR serialization is split into `hnix-store-nar` so it can receive updates independently.
