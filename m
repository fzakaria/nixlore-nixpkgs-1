From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] libgit2: 1.8.4 -> 1.9.0 (also pygit2 update)
Date: Wed, 22 Jan 2025 04:40:27 +0000
Message-ID: <373096.c2606280960@nixpkgs.nixlore.dev>
In-Reply-To: <373096@nixpkgs.nixlore.dev>
References: <373096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373096#issuecomment-2606280960
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixStatic` is already broken on `master`, because `pkgsStatic.git` is. This PR isn’t regressing it, so no worries there.

We were already patching `libgit2-glib` for 1.8.0; I’ve added a patch for 1.9.0 that is already used by Homebrew. That should fix a handful of the failures.

`cargo-update` was fixed with a bump. It looks like GitButler would be fixed with an update too but there‘s some cursed Cargo fetcher thing that makes that not just a matter of `nix-update`.

`cargo-generate` and `nix-init` look like they just need Cargo patches to bump their indirect `git2` dependencies. Hopefully `nix-init` can be fixed upstream as with the last `libgit2` bump.

Nothing else really looks concerning, assuming that the `libgit2-glib` patch fixes its downstream users. Probably a good time for another `nixpkgs-review` run.
