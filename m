From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/update: Set nix-update-script by default
Date: Sat, 06 Jul 2024 20:36:16 +0000
Message-ID: <325074.c2211960434@nixpkgs.nixlore.dev>
In-Reply-To: <325074@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2211960434
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Addressing https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2211821719

> It will slow down `update.nix` significantly for maintainers with many packages by attempting to download stuff that does not support it.

This is a fair point. The question is whether it's worth spending that extra bandwidth in order to keep packages more up-to-date.

> For packages with multiple sources, it can update src while the other ones will remain stale. This might cause r-ryantm to open a broken PR (not all packages are covered by tests).

For linux, builds are built (and if tests are available, tests are run). `nix-update-script` doesn't currently support 

For darwin, broken PRs are a valid concern, but that's true for all PRs that touch darwin and is something that should probably be solved.

> It will override r-ryantm’s native update sources, not sure what the effect can be.

@r-ryantm uses https://repology.org/ to detect if there's a new version that's been included to a different downstream package repository, and naively tries to update the version and the hash. `nix-update-script` should be strictly better.

> It might update to versions that are not considered stable (e.g. odd-unstable version scheme).

This is also a valid concern.

## Addressing https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2211824267

> Famous last words
> A failure creeping an already massive package database?

You misunderstand what a failure looks like. `maintainers/scripts/update.nix` returns a non-zero exit code for that package, and a PR is not made.

> Why does it feel redundant?

The same line, repeated hundreds if not thousands of times, is redundant. Yes, it's not much storage-wise, but my concern is more about the repeated work, not the reduced code quality.

> You are trying to fix a failure of documentation by burying this poorly documented feature in all packages?

...Yes, I guess?

> As an example, Just do a small research about splicing and explain like I am five why python3.pkgs.pygame is different from python3Packages.pygame.

I don't get what point you are trying to make here, or how it relates to the broader discussion here.

> Your comparison could not be more unconvincing.
>
> Globally setting strictDeps as true deals directly with the core task of Nixpkgs, namely, building software, especially, cross-aware building environments.

This directly deals with that same core task by ensuring that the software that is built is more up-to-date.

> Setting an out-of-tree updater script? Why? Just to save less than 700 (the files I have found by rg) * 50 (the size of line including it) = 35000 bytes in a 380M repo and https://github.com/NixOS/nixpkgs/issues/320528?

See my previous comments. There are more reasons than just saving memory (and that's not even a valid reason, as due to the way git works, those older versions will also be saved.

> Hum, nice. Injecting a third party project in all expressions and packages, [what could go wrong](https://cve.mitre.org/)?
>
> What if tomorrow [the repo disappear](https://github.com/samueldr/nix-top)?

Auto-updates fail. Nothing bad happens, and once someone forks it, life continues as normal.

> What if they change the implementation to an otherwise badly supported framework?
Or maybe worse, they do not update the framework [despite it being deprecated and insecure](https://developer.palemoon.org/build/linux/)?

The worst that can happen is that auto-updates fail, or maybe there's an RCE that allows for the PR contents to be arbitrarily changed. Since manual merges / reviews are necessary by a commiter or a package maintainer, this is also fine.

> What if their repo is [social-hacked](https://gist.github.com/thesamesam/223949d5a074ebc3dce9ee78baad9e27)?

Auto-updates fail or the PR contents can be arbitrarily changed.

> Oh, the auto update fails, and that's it. Never mind.

There are other possible effects too.

## Addressing https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2211828617

> Ryanbot does not test it over Darwin. Example: https://github.com/NixOS/nixpkgs/pull/324211

Are you sure this is not because `platforms = lib.platforms.unix`? I am aware that OSX is Unix (even in Nixpkgs: https://github.com/NixOS/nixpkgs/blob/552844e624a1eff36e04cf223ebc69c353a42f02/lib/systems/inspect.nix#L94), but it just might not be tested by @r-ryantm due to some bug.

If darwin is just straight up never tested, is there a technological reason why?

## Addressing https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2211944596

> Would the bot be able to tell if the update script has any chance of working? The nice thing about a default is that it doesn’t imply that.

Yes. `nix-update-script` fails if the way the derivation is constructed means that it can't update.
