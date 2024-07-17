From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce nixfmt on new files and changed files that were already formatted
Date: Wed, 17 Jul 2024 03:37:54 +0000
Message-ID: <326407.c2232306419@nixpkgs.nixlore.dev>
In-Reply-To: <326407@nixpkgs.nixlore.dev>
References: <326407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326407#issuecomment-2232306419
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, just noticing a problem: If we start doing this, we need to have `all-packages.nix` (and similarly often updated files) formatted, because otherwise somebody else will have to format it and cause merge conflicts for everybody else. https://github.com/NixOS/nixpkgs/pull/322537 is "smart" by avoiding any conflicts, but for the case of often updated files this backfires.

My proposed solution to this is to change this PR to enforce formatting of changed files only if they were previously formatted already, so that e.g. it wouldn't be enforced for all files that aren't part of the treewide reformat, including `all-packages.nix`. We can deal with these special files in the future at some point instead (e.g. see [here](https://github.com/NixOS/nixfmt/issues/223))

Edit: Now implemented, this makes this PR way more independent of the original one, there's no more need to merge them together :)
