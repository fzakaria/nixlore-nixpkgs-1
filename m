From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] python3Packages.vacuum-map-parser-base: 0.1.3 -> 0.1.5
Date: Wed, 07 May 2025 18:29:34 +0000
Message-ID: <404756.c2859809978@nixpkgs.nixlore.dev>
In-Reply-To: <404756@nixpkgs.nixlore.dev>
References: <404756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404756#issuecomment-2859809978
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to home-assistant, but 26 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the home-assistant branch, rebase your PR onto the merge base with the home-assistant branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/home-assistant HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto 52d87457d46c89226cea4c543d2119fb6b5d37f4 e7072d135f40c89bbb37fc5316dd9723967ee06a
  git push --force-with-lease
  ```
