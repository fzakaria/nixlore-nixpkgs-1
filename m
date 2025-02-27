From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [24.11] pyfa: 2.60.2 -> 2.61.3
Date: Thu, 27 Feb 2025 04:14:53 +0000
Message-ID: <383826.c2686820521@nixpkgs.nixlore.dev>
In-Reply-To: <383826@nixpkgs.nixlore.dev>
References: <383826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383826#issuecomment-2686820521
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to release-24.11, but 50157 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the release-24.11 branch, rebase your PR onto the merge base with the release-24.11 branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/release-24.11 HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto 1d95cb5fa7a38717172e090d54338ca8daef8a86 a86b3e2d010c106a66ef993f185188451f287482
  git push --force-with-lease
  ```
