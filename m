From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.google-cloud-asset: refactor
Date: Wed, 21 May 2025 19:59:19 +0000
Message-ID: <409253.c2899087495@nixpkgs.nixlore.dev>
In-Reply-To: <409253@nixpkgs.nixlore.dev>
References: <409253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409253#issuecomment-2899087495
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to python-updates, but 1656 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the python-updates branch, rebase your PR onto the merge base with the python-updates branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/python-updates HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto 489293fffc65c3d60f7361ef67e9211dc42263bd 873183508cf8cdb6751f24d31fc01122fd1797f1
  git push --force-with-lease
  ```
