From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mini-RFC: Tagging GNOME collection for updating purposes
Date: Wed, 17 Jul 2024 21:32:42 +0000
Message-ID: <327572.c2234357881@nixpkgs.nixlore.dev>
In-Reply-To: <327572@nixpkgs.nixlore.dev>
References: <327572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327572#issuecomment-2234357881
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the goal is to be able to run `nix-shell maintainers/scripts/update.nix` (with a certain argument) upon the gnome packages that need to go through the staging -> staging-next -> master cycle, and then once that finishes to run `nix-shell maintainers/scripts/update.nix` again for the rest of the gnome packages?

Currently, for minor releases, I typically do the following:

1. Run update scripts for all GNOME packages.
2. Create two branches `gnome` and `gnome-staging`
3. For each of them, drop commits unsuitable for their target branch using `git rebase --interactive`. (Hoping I remember the where each package goes correctly.)
4. Open both PRs simultaneously. (Since for minor releases, lockstep update are not usually necessary except for maybe stuff like `gnome-shell` × `mutter`.)
