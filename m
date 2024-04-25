From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proposal: move tooling that's used within nixos and nixpkgs in-tree
Date: Thu, 25 Apr 2024 06:58:50 +0000
Message-ID: <306721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306721
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently we have some important tooling developed out-of-tree:
* [nix-update](https://github.com/Mic92/nix-update), used as an update script and even recommended in the nixpkgs manual itself
* [nixpkgs-update](https://github.com/ryantm/nixpkgs-update), used by the update bot
* ~~[calamares-nixos-extensions](https://github.com/NixOS/calamares-nixos-extensions), used in the graphical ISOs~~ finally moved into nixpkgs!
* [nix-init](https://github.com/nix-community/nix-init), used as a way to generate new package expressions, with explicitly designed support for nixpkgs
etc.
(There may be more projects that I've not recalled offhand.)

However, if we want to fix issues, this depends on an external project, which in almost all cases has a bus factor of 1. Therefore we are hindered by the pace of external development rather than being able to solve our own problems in-tree. Checking the list of open, unresponded-to issues and PRs in the above repos should give a good idea of the concern.

It also prevents community consensus from being able to improve said tooling, instead depending on a single maintainer to respond and agree.

If there's no defensible objection, I propose moving such tooling in-tree.

CC @Mic92 @ryantm @vlinkz @figsoda for the projects mentioned above

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306721
