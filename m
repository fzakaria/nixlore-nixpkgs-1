From: "henkkuli" <henkkuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/factorio: better support for Factorio mods
Date: Sat, 15 Mar 2025 21:39:31 +0000
Message-ID: <388285.c2727011341@nixpkgs.nixlore.dev>
In-Reply-To: <388285@nixpkgs.nixlore.dev>
References: <388285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388285#issuecomment-2727011341
X-GitHub-Login: henkkuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I actually considered implementing something you have done, including a repository that mirrors the mod portal database, but then decided against that as resolving the mod dependencies is more complicated than just listing compatible versions of requirements. I think that during the development of my locking tool I found some mods for which the correct versions of dependencies were something different than just the newest versions. Unfortunately I no longer remember which one it was.

I agree that this is quite opionated now. But I don't really see other sensible ways, apart from maybe downloading the mods using the game, then copying them to your configuration repository, and then listing all of the mods in the mod list. And I think this is too tedious to be considered a viable alternative. I think the best would be if the game-created `mod-list.json` would contain all the necessary locking information, but unfortunately it does not even include versions of the mods, let alone their hashes.

I agree that in an ideal world one would just list the mods they want to install and Nix would do the rest. But we don't live in this ideal world. You need a 3rd party tool to find which versions of mods you need to install, and also to download the mods to nix store. Doing either of these by hand is not viable.

I don't know how `emacsPackages` and `haskellPackages` manage to avoid a lock file. I assume that, on the one hand, the different packages are solving orthogonal problems so that there are few conflicts, and, on the other hand, the maintainers of those packages try to keep them as forward compatible as possible. Those systems might also support installing multiple versions of the same package simultaneously, which Factorio definitely does not support.

I don't see a better way to implement mod support for Factorio. If someone one day comes up with a better solution, we can switch to that. Until then, I think we should merge this PR (after I address the comments).
