From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixVersions.nix_2_26: cross-compiled nix fails to evaluate
Date: Tue, 18 Feb 2025 19:07:32 +0000
Message-ID: <381952.c2666682397@nixpkgs.nixlore.dev>
In-Reply-To: <381952@nixpkgs.nixlore.dev>
References: <381952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381952#issuecomment-2666682397
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be specific to the Nixpkgs packaging. I was able to cross-build with `nix build .#nix-everything-armv6l-unknown-linux-gnueabihf --override-input nixpkgs nixos-unstable` yesterday.

I didn't spot an obvious mistake in the Nixpkgs-specific files. My plan is to first incorporate the otherwise unrelated changes in https://github.com/NixOS/nix/pull/12503 and then hopefully fix this issue.

I hope the flake is a usable workaround for now.
