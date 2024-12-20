From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] RFC: Add gcc offloading to GPUs
Date: Fri, 20 Dec 2024 19:12:47 +0000
Message-ID: <366903.c2557578917@nixpkgs.nixlore.dev>
In-Reply-To: <366903@nixpkgs.nixlore.dev>
References: <366903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366903#issuecomment-2557578917
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to master, but 1749 commits from the release-24.11 branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the release-24.11 branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to release-24.11
- If the changes should go to the master branch, rebase your PR onto the merge base with the master branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-24.11 HEAD)
  git rebase --onto 1d95cb5fa7a38717172e090d54338ca8daef8a86 10bb3fa3691bd8ce349fab49f1a045072c6ddac4
  git push --force-with-lease
  ```
