From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ansible_2_16: update of patch version
Date: Thu, 16 Jan 2025 11:53:48 +0000
Message-ID: <374142.c2595321072@nixpkgs.nixlore.dev>
In-Reply-To: <374142@nixpkgs.nixlore.dev>
References: <374142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374142#issuecomment-2595321072
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to staging-24.11, but 30062 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the staging-24.11 branch, rebase your PR onto the merge base with the staging-24.11 branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-24.11 HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto 1d95cb5fa7a38717172e090d54338ca8daef8a86 fd5197d905bf00a6bf138990ef5c4c0947d47dbf
  git push --force-with-lease
  ```
