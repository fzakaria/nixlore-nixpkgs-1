From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: fix build with clang 16
Date: Sun, 19 Nov 2023 22:12:15 +0000
Message-ID: <268191.c1817993845@nixpkgs.nixlore.dev>
In-Reply-To: <268191@nixpkgs.nixlore.dev>
References: <268191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268191#issuecomment-1817993845
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I concede it's weird because it builds fine when I do `nix shell nixpkgs#helix` but when I add it to my home-manager config (there is a built-in [`programs.helix.enable`](https://nix-community.github.io/home-manager/options.html#opt-programs.helix.enable)) I get the error. It was building fine before the patch with home-manager. Could you try that maybe?

If I set `programs.helix.enable` in my Home Manager config and build it, it builds successfully. I’m currently tracking a local branch from master with a few other commits that haven’t been merged yet.

> It might be a coincidence but I figured since the error originates from the patched file and they didn't update that derivation in home-manager since I had it working, it must be related.

Is [this][1] your flake? It has Home Manager following nixos-unstable, which is behind master and nixpkgs-unstabl. nixos-unstable doesn’t have the fix in this PR yet.

`nix shell` would work with that flake because `nix.registry` isn’t being set up for Darwin, and the default for nixpkgs is `github:NixOS/nixpkgs/nixpkgs-unstable`, which does have the change.

[1]: https://github.com/beeb/.dotfiles/blob/091146d641bee0ffcaa45e399c8d2a2f545e58c8/flake.nix
