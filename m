From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vm build via linux-builder vm sometimes fails on macOS when copying files to nix-store-image
Date: Mon, 04 Mar 2024 12:03:38 +0000
Message-ID: <292737.c1976429385@nixpkgs.nixlore.dev>
In-Reply-To: <292737@nixpkgs.nixlore.dev>
References: <292737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292737#issuecomment-1976429385
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After another look at the the logs above, the problem is not that [nixos/lib/make-disk-image.nix](https://github.com/NixOS/nixpkgs/blob/c981cb00dd1a78970addf91aa8c381a8c45fddb4/nixos/lib/make-disk-image.nix#L517-L521) underestimates the capacity but does not make sure that enough inodes are available (the output of `tune2fs -l` in my last comment shows that the raw image has no free inodes left).

I tested this in a [local branch](https://github.com/pitkling/nixpkgs/blob/9b21ad8d217c8d3eba3e239733e2d83d072c7046/nixos/lib/make-disk-image.nix#L511-L513) by adding `-N $numInodes` to the mkfs call (`$numInodes` is already computed by [`make-disk-image.nix`](https://github.com/NixOS/nixpkgs/blob/9b4937d421802387d5c71b621ab0691b24ec68e4/nixos/lib/make-disk-image.nix#L477)). With this, the flake succeeds.

I couldn't find whose maintaining `make-disk-image.nix`, but @samueldr added the inodes computation a few years back, so maybe he knows whether it is a good idea to explicitly add the inodes number to the `mkfs` call or whether there is a better way to handle this?
