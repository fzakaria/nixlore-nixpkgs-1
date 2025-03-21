From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pylamarzocco: 1.4.7 -> 1.4.9
Date: Fri, 21 Mar 2025 23:58:58 +0000
Message-ID: <391775.c2744699181@nixpkgs.nixlore.dev>
In-Reply-To: <391775@nixpkgs.nixlore.dev>
References: <391775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391775#issuecomment-2744699181
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to home-assistant, but 3186 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the home-assistant branch, rebase your PR onto the merge base with the home-assistant branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/home-assistant HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto f0401eb26c75ecf026b2d6944584885674fd0cc7 750fef2a6310c764911e49a04c88d7c3c6d88585
  git push --force-with-lease
  ```
