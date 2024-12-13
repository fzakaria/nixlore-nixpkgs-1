From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: 1.9.2 -> 2.1.0
Date: Fri, 13 Dec 2024 02:23:36 +0000
Message-ID: <360844.c2540393556@nixpkgs.nixlore.dev>
In-Reply-To: <360844@nixpkgs.nixlore.dev>
References: <360844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360844#issuecomment-2540393556
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to nixos-unstable, but 1962 commits from the master branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the master branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to master
- If the changes should go to the nixos-unstable branch, rebase your PR onto the merge base with the nixos-unstable branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/nixos-unstable HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto a73246e2eef4c6ed172979932bc80e1404ba2d56 c99ef045eb3e4fd67eefaeb4d3fb7c54f6941f05
  git push --force-with-lease
  ```
