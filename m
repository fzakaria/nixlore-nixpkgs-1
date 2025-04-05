From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Merge "master-with-treewide-nixfmt" into haskell-updates
Date: Sat, 05 Apr 2025 12:26:33 +0000
Message-ID: <395864.c2780696236@nixpkgs.nixlore.dev>
In-Reply-To: <395864@nixpkgs.nixlore.dev>
References: <395864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395864#issuecomment-2780696236
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to haskell-updates, but 2030 commits from the master branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the master branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to master
- If the changes should go to the haskell-updates branch, rebase your PR onto the merge base with the haskell-updates branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/haskell-updates HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 646c26ebd028cf8a50d25d7c54f3f548708d4de2 3b48b2eb41f0bcd2c0551cd1c2457fdae806c7a3
  git push --force-with-lease
  ```
