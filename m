From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] [24.11] exegol: 4.3.9 -> 4.3.10
Date: Thu, 13 Mar 2025 03:12:14 +0000
Message-ID: <389419.c2719719412@nixpkgs.nixlore.dev>
In-Reply-To: <389419@nixpkgs.nixlore.dev>
References: <389419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389419#issuecomment-2719719412
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to nixos-24.11, but 89 commits from the release-24.11 branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the release-24.11 branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to release-24.11
- If the changes should go to the nixos-24.11 branch, rebase your PR onto the merge base with the nixos-24.11 branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/nixos-24.11 HEAD) $(git merge-base upstream/release-24.11 HEAD)
  git rebase --onto ebe2788eafd539477f83775ef93c3c7e244421d3 ee349bfb8c8c6d773f336011cf51867c5487e740
  git push --force-with-lease
  ```
