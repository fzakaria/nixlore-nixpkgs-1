From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify: 1.2.48.405.gf2c48e6f -> 1.2.59.514.g834e17d4; fix update script
Date: Sun, 27 Apr 2025 11:39:38 +0000
Message-ID: <402258.c2833413531@nixpkgs.nixlore.dev>
In-Reply-To: <402258@nixpkgs.nixlore.dev>
References: <402258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402258#issuecomment-2833413531
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to nixos-unstable, but 2 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the nixos-unstable branch, rebase your PR onto the merge base with the nixos-unstable branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/nixos-unstable HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto f944492dbe9fa95be1d8d7b77add3f54a894ddc4 0c3b9eb37b12153e508ef0cc8479283341b36a3a
  git push --force-with-lease
  ```
