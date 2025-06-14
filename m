From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkFarm: allow files/directories with leading dashes
Date: Sat, 14 Jun 2025 13:35:09 +0000
Message-ID: <416676.c2972767468@nixpkgs.nixlore.dev>
In-Reply-To: <416676@nixpkgs.nixlore.dev>
References: <416676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416676#issuecomment-2972767468
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to master, but 516 commits from the python-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the python-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to python-updates
- If the changes should go to the master branch, rebase your PR onto the merge base with the master branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/python-updates HEAD)
  git rebase --onto 329fd2121fe48e2e6ce16fb018133a5c19e6d377 d2c984fd5d00fbafe25a6b113e7882842da0c6f2
  git push --force-with-lease
  ```
