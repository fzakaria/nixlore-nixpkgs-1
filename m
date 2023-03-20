From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Store derivation src data in a json file
Date: Mon, 20 Mar 2023 23:54:34 +0000
Message-ID: <295033.c1988793142@nixpkgs.nixlore.dev>
In-Reply-To: <295033@nixpkgs.nixlore.dev>
References: <295033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295033#issuecomment-1988793142
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * It establishes a clear separation between content that needs to be updated by humans vs. content that can be updated by a machine

I would argue this distinction is a bit arbitrary. It is just as well feasible for machines to safely do other stuff – first thing that comes to mind is detecting patches that have already been applied and removing it from patches (I have plans for implementing that).

> * It removes the need for a lot of hacky heuristics in [Mic92/nix-update](https://github.com/Mic92/nix-update) and [ryantm/nixpkgs-update](https://github.com/ryantm/nixpkgs-update)

In my experience, the harder part are heuristics for determining the update policy. This is trivial in package managers with registries, just look at the latest available version matching some constraints in the human part. But for general software, this is not enough.

For example, we would want to express things like:
- [stable releases have even minor component of version](https://github.com/NixOS/nixpkgs/blob/803fcdfaff2184f3539cd50feda829e62f0caceb/pkgs/development/libraries/glib/default.nix#L278)
- [tarball URLs are based on template pattern](https://github.com/NixOS/nixpkgs/blob/803fcdfaff2184f3539cd50feda829e62f0caceb/pkgs/applications/audio/reaper/default.nix#L24)
- [there is a secondary hash that needs updating](https://github.com/NixOS/nixpkgs/blob/803fcdfaff2184f3539cd50feda829e62f0caceb/pkgs/applications/networking/instant-messengers/fractal/default.nix#L53))

And as far as I can tell, the conclusion was pretty much that this is too hard so it is best left for a general purpose programming language (e.g. `updateScript`). At that point, I doubt discarding the heuristics for updating the code gives us much.

> * Tooling shouldn't need to modify/generate Nix at all. The value model of Nix is just JSON with functions, but you can't reasonably generate useful functions, so you might as well not use Nix and generate JSON instead. All processing of that JSON can be done in a separate, human-written Nix file.

As mentioned, we would need at least some form of templating so why just not use Nix’s string interpolation and `let` bindings. Sure the lockfile could be denormalized but we would still need the [normal form](https://en.wikipedia.org/wiki/Database_normalization) somewhere that the update tool can read. So we are either back to heuristics, or [trying to come up with a generic enough policy format](https://mikehadlow.blogspot.com/2012/05/configuration-complexity-clock.html).

> * This moves more towards standardization, maybe allowing third-parties to also use the same approach and tooling, and in general having more stable guarantees

Is allowing third-party tools actually worth it? Maybe time would be better spent on the [update script protocol](https://github.com/NixOS/nixpkgs/pull/200951) (which, I now realize, would probably be of interest to the team).

But even if the standardization is desired, this can at best be the last step. Again, update policy would need to be formalized before it can be useful.
