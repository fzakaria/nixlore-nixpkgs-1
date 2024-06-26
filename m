From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: format all inactive Nix files
Date: Wed, 26 Jun 2024 01:22:49 +0000
Message-ID: <322537.patch.4f0dadbf38ee@nixpkgs.nixlore.dev>
In-Reply-To: <322537@nixpkgs.nixlore.dev>
References: <322537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322537/commits/4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After final improvements to the official formatter implementation,
this commit now performs the first treewide reformat of Nix files using it.
This is part of the implementation of RFC 166.

Only "inactive" files are reformatted, meaning only files that
aren't being touched by any PR with activity in the past 2 months.
This is to avoid conflicts for PRs that might soon be merged.
Later we can do a full treewide reformat to get the rest,
which should not cause as many conflicts.

A CI check has already been running for some time to ensure that new and
already-formatted files are formatted, so the files being reformatted here
should also stay formatted.

This commit was automatically created and can be verified using

    nix-build https://github.com/infinisil/treewide-nixpkgs-reformat-script/archive/a08b3a4d199c6124ac5b36a889d9099b4383463f.tar.gz \
      --argstr baseRev b32a0943687d2a5094a6d92f25a4b6e16a76b5b7
    result/bin/apply-formatting $NIXPKGS_PATH
---
[nixlore: this commit changes 21293 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc.patch
