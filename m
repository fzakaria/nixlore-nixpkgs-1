From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Backport 364213 to release 24.05
Date: Sun, 22 Dec 2024 15:16:44 +0000
Message-ID: <367391.c2558489441@nixpkgs.nixlore.dev>
In-Reply-To: <367391@nixpkgs.nixlore.dev>
References: <367391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367391#issuecomment-2558489441
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to nixos-24.05, but 30 commits from the release-24.05 branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the release-24.05 branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to release-24.05
- If the changes should go to the nixos-24.05 branch, rebase your PR onto the merge base with the nixos-24.05 branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/nixos-24.05 HEAD) $(git merge-base upstream/release-24.05 HEAD)
  git rebase --onto 72d11d40b9878a67c38f003c240c2d2e1811e72a 30761079c4e7bd969ade4a75bad3720e3fbaeb26
  git push --force-with-lease
  ```
