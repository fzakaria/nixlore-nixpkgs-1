From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: format all inactive Nix files
Date: Tue, 10 Dec 2024 17:49:14 +0000
Message-ID: <363995.patch.d9d87c519600@nixpkgs.nixlore.dev>
In-Reply-To: <363995@nixpkgs.nixlore.dev>
References: <363995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363995/commits/d9d87c51960050e89c79e4025082ed965e770d68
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
      --argstr baseRev 0128fbb0a58f0c85aeaf316b0dfa343246b929c2
    result/bin/apply-formatting $NIXPKGS_PATH
---
[nixlore: this commit changes 21586 files, too many to show as a patch.]

The whole patch: https://github.com/NixOS/nixpkgs/commit/d9d87c51960050e89c79e4025082ed965e770d68.patch
