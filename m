From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Update package.nix
Date: Sun, 29 Dec 2024 10:24:40 +0000
Message-ID: <368864.c2564679236@nixpkgs.nixlore.dev>
In-Reply-To: <368864@nixpkgs.nixlore.dev>
References: <368864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368864#issuecomment-2564679236
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to nixos-unstable, but 439 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the nixos-unstable branch, rebase your PR onto the merge base with the nixos-unstable branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/nixos-unstable HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto 634fd46801442d760e09493a794c4f15db2d0cbb a4cb0cad42ccf1b8fbe517721353e957bb314dfa
  git push --force-with-lease
  ```
