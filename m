From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/build-support/node: add fetchBunDeps and bun build hooks
Date: Wed, 11 Jun 2025 12:01:40 +0000
Message-ID: <414837.c2962410816@nixpkgs.nixlore.dev>
In-Reply-To: <414837@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837#issuecomment-2962410816
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how useful it can be to this PR, but a while back I tried to make my own implementation of a nix dependency fetcher for bun, but way more similar (in terms of api) to pnpm's `fetchDeps`, which uses `bun install --backend copyfile` to get a `node_modules` where everything is just "there", without hardlinks (which is the default bun behavior). 

I did some minor testing at the time to try to make sure the FOD would build the same on different architectures and have since been using my fetchdeps in a private project which has not failed me so far, despite multiple rebuilds on different nixpkgs revisions.

What I made can be found on my git forge: https://git.uku3lig.net/ISITECH/tcl-guessr/src/commit/15a46e05c05e8a01706262fb909b86203017e536/nix/derivation.nix#L14-L50

(Please note that the other private package I have has a more "traditional" installPhase which copies node_modules into the store and uses makeWrapper for the entrypoint, which has worked flawlessly in my usecase)
