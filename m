From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Sun, 03 Dec 2023 06:10:51 +0000
Message-ID: <269356.c1837382338@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1837382338
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil please see in particular the last two commits.

The OfBorg update (which cannot be undraftified until this PR merges) is:

- https://github.com/NixOS/ofborg/pull/660

The following PR reverts the migration mechanism:

- https://github.com/NixOS/nixpkgs/pull/271819

It also:
- runs the `lib/tests/release.nix` checks from `ct/default.nix`
- enables an additional check that `release-attrpaths-superset.nix` generates exactly the same set of outpaths that the old slow ofborg script produces.  This additional check cannot be done from inside a derivation, so it can't be done via a migration mechanism like the current PR uses to check that the attrpaths evaluate.

Once the `lib/tests/release.nix` checks are run from `ct/default.nix`, ofborg no longer needs special knowledge of that part of nixpkgs' internal structure:

- https://github.com/NixOS/ofborg/pull/661

I would like to do something similar for all the [other elements in that `vec![]` in ofborg](https://github.com/NixOS/ofborg/blob/de415d372959b7e6fc6b2f6c95f0c21e5010348d/ofborg/src/tasks/eval/nixpkgs.rs#L440-L562), eventually reducing it to a single command.  This will put nixpkgs back in control of its own CT again.
