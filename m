From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.psycopg2: 2.9.9 -> 2.9.10
Date: Sat, 14 Dec 2024 15:32:00 +0000
Message-ID: <365094.c2543156260@nixpkgs.nixlore.dev>
In-Reply-To: <365094@nixpkgs.nixlore.dev>
References: <365094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365094#issuecomment-2543156260
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to master, but 1176 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the master branch, rebase your PR onto the merge base with the master branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto 5505316e2cd938b41008e92d54e9cba88819b569 0de86d8d8fc590f1c19ab7fee72fc395b71bf246
  git push --force-with-lease
  ```
