From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uvloop: use system libuv
Date: Tue, 12 Nov 2024 18:36:14 +0000
Message-ID: <351870.c2471287459@nixpkgs.nixlore.dev>
In-Reply-To: <351870@nixpkgs.nixlore.dev>
References: <351870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351870#issuecomment-2471287459
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to python-updates, but 1263 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the python-updates branch, rebase your PR onto the merge base with the python-updates branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/python-updates HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto df07f2434ab2dc7f52e9479ff77688aa286dc22a c0c77416acb81f698a292bae7bf3c1d524d421d9
  git push --force-with-lease
  ```
