From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.labelbox: 6.6.0 -> 6.10.0
Date: Wed, 21 May 2025 21:22:23 +0000
Message-ID: <407797.c2899280778@nixpkgs.nixlore.dev>
In-Reply-To: <407797@nixpkgs.nixlore.dev>
References: <407797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407797#issuecomment-2899280778
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to python-updates, but 1518 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the python-updates branch, rebase your PR onto the merge base with the python-updates branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/python-updates HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto 489293fffc65c3d60f7361ef67e9211dc42263bd dcb6e63f2b6f0c872c22c7e34f61a2de7576d19d
  git push --force-with-lease
  ```
