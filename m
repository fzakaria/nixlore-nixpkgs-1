From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fix hypergiant overrides
Date: Tue, 25 Mar 2025 19:11:58 +0000
Message-ID: <393168.c2752279520@nixpkgs.nixlore.dev>
In-Reply-To: <393168@nixpkgs.nixlore.dev>
References: <393168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393168#issuecomment-2752279520
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to master, but 7677 commits from the release-24.11 branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the release-24.11 branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to release-24.11
- If the changes should go to the master branch, rebase your PR onto the merge base with the master branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-24.11 HEAD)
  git rebase --onto 1d95cb5fa7a38717172e090d54338ca8daef8a86 f0946fa5f1fb876a9dc2e1850d9d3a4e3f914092
  git push --force-with-lease
  ```
