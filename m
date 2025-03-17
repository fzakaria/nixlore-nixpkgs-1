From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/77] haskell.compiler.ghc96{3,4}: fix builds on aarch64-linux
Date: Mon, 17 Mar 2025 14:20:35 +0000
Message-ID: <390686.c2729698125@nixpkgs.nixlore.dev>
In-Reply-To: <390686@nixpkgs.nixlore.dev>
References: <390686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390686#issuecomment-2729698125
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to haskell-updates, but 76 commits from the master branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the master branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to master
- If the changes should go to the haskell-updates branch, rebase your PR onto the merge base with the haskell-updates branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/haskell-updates HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto a2a66180ba7717b24f5d595e4c0f88e94b698129 a9cef39def4401119d75df4a4edce3a358bbf76f
  git push --force-with-lease
  ```
