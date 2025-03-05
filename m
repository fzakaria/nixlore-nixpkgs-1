From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [release-24.11] Firefox: 135.0.1 -> 136.0, 128.7.0esr -> 128.8.0esr
Date: Wed, 05 Mar 2025 01:02:34 +0000
Message-ID: <387145.c2699439792@nixpkgs.nixlore.dev>
In-Reply-To: <387145@nixpkgs.nixlore.dev>
References: <387145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387145#issuecomment-2699439792
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to master, but 6968 commits from the release-24.11 branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the release-24.11 branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to release-24.11
- If the changes should go to the master branch, rebase your PR onto the merge base with the master branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-24.11 HEAD)
  git rebase --onto 1d95cb5fa7a38717172e090d54338ca8daef8a86 3362e63a72db60d2f89903d502fc19d5a3f0c87c
  git push --force-with-lease
  ```
