From: "ddz" <ddz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvi: Fix build by applying Debian patches and enabling wide chars
Date: Mon, 15 Sep 2025 14:27:25 +0000
Message-ID: <410629.c3292466561@nixpkgs.nixlore.dev>
In-Reply-To: <410629@nixpkgs.nixlore.dev>
References: <410629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410629#issuecomment-3292466561
X-GitHub-Login: ddz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered this PR after authoring and opening this one: https://github.com/NixOS/nixpkgs/pull/442968

The notable difference is in how the debian patches are applied. My PR uses the in-tree script at `maintainers/scripts/debian-patches.sh` to create the `debian-patches.nix` file vs. downloading the debian-extras as yours does. I also tried to maintain the existing nixpkgs configure flags vs. adopting all of the Debian package's configure flags. I don't see a strong reason to favor one approach over the other, just that debian-patches.nix is already used in a number of other places in the tree.

It appears that you are a heavier user of `nvi` than I am, I'm happy to combine the approaches in these two PRs. I mostly want `nvi` to work again as a lightweight editor in my system packages.
