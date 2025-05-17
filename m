From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] feat(perlPackages): add CPAN packages required by LedgerSMB
Date: Sat, 17 May 2025 19:09:51 +0000
Message-ID: <404421.r2848377230@nixpkgs.nixlore.dev>
In-Reply-To: <404421@nixpkgs.nixlore.dev>
References: <404421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404421#pullrequestreview-2848377230
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To recap what we discussed on matrix:

1. Please review our [Commit Conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) and reword/split your commits appropriately; their titles must follow very specific patterns as defined in our documentation. Don't forget to squash your intermediate/`fixup` commits.
    * This means that if you're adding 160 packages, we want to see 160 commits and no fixup/style/formatting commits after those.
2. You're accidentally changing packages that cause mass rebuilds. Please remove your changes to `TermTable` and any other dependencies that aren't related to your package additions.
    * Forgive our knee-jerk reaction to this, but Nixpkgs is part of the critical dependency path for several downstreams, and large, unexplained rebuilds are often the sign that something nefarious is afoot.
    * You can add these mass-rebuild changes to a separate PR targeting the `staging` branch.
4. Please add your maintainer information to maintain these packages. More information is available in the [Maintainers' README](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md).
5. It might be best to remove these packages from `perl-packages.nix` and move them to `development/perl-modules`, or ideally `by-name`.
