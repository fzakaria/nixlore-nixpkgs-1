From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.nanoparquet: fixed build
Date: Sat, 01 Mar 2025 22:24:55 +0000
Message-ID: <385275.c2692447946@nixpkgs.nixlore.dev>
In-Reply-To: <385275@nixpkgs.nixlore.dev>
References: <385275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385275#issuecomment-2692447946
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to r-updates, but 239 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the r-updates branch, rebase your PR onto the merge base with the r-updates branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/r-updates HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto 7be7dbf631699c175d5adbfc9d07d82b11618bd7 47c271667487cdcaa24c88d9b18b2df2bc47c30f
  git push --force-with-lease
  ```
