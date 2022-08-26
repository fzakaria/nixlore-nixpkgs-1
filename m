From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package structure
Date: Fri, 26 Aug 2022 15:45:19 +0000
Message-ID: <295042.c1988794656@nixpkgs.nixlore.dev>
In-Reply-To: <295042@nixpkgs.nixlore.dev>
References: <295042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295042#issuecomment-1988794656
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cleanly separating package definitions and nixos,

Why though?

I highly agree with the kind of profound insight someone shared at NixCon 2018 (iirc) that `nixpkgs` is an automated knowledge system.
Reasoning from there, I'll add that knowledge does not stop at some constructed architectural boundary.
I'd favor a functional directory layout over a layout primarily dictated by implementation aspects.

We'd have for example the following files

 - `nixpkgs/package-set.nix` <- `pkgs/top-level/all-packages.nix`, references all other packages
 - `nixos/lib/default.nix`: `nixosSystem` and friends
 - `lib/lib/default.nix`: `lib/default` like NixOS, is primarily a library
 - `lib/manual/*.md`
 - `postgresql/package/default.nix`
 - `postgresql/nixos/default.nix` <- `nixos/modules/services/postgresql.nix` (or wherever it is)
 - `postgresql/nixos/manual.md`
 - `postgresql/release-notes/22.05.md`
 - `postgresql/nixos/test/default.nix`
 - `postgresql/nixos/test/backup.nix`
 - `haskell/packages/....nix` <- `pkgs/development/haskell-modules/....nix`
 - `hasura/package/default.nix`: references `haskellPackages` just like today
 - ...

I believe this to be much more human-friendly, as everything postgres is in one place, instead of spread out across the tree.

(btw, personalized release notes? heck yeah! this gets us halfway there)

I'll also note that this structure is similar to a flake. Convergent evolution I'd say. Both are functional divisions as opposed to technical. We may or may not be able to exploit the similarity.

One flaw perhaps is to have a large amount of files in the root of the repo. We can improve this by moving all concepts into a `/concept` directory. That way the GitHub "front page" doesn't freak out, and you can `ls` your repos without regrets.
What's not a flaw is to have a large directory. I consider that a feature, because it removes all of the entropy added by the current hierarchy.
Another issue I didn't address is the collisions between similarly named packages. We can resolve these in a similar way we resolve them in `pkgs.*`.

A functional directory layout might also help us not try to lovingly cram everything into passthru, because the derivation is not always the right functional key for everything. (inspired by https://github.com/NixOS/nixos-search/issues/506#issuecomment-1228567588)
