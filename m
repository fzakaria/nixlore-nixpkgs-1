From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs_{18,20}: fix build with LLVM 19
Date: Sun, 17 Nov 2024 08:16:23 +0000
Message-ID: <356408.c2481021746@nixpkgs.nixlore.dev>
In-Reply-To: <356408@nixpkgs.nixlore.dev>
References: <356408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356408#issuecomment-2481021746
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to llvm-19, but 330 commits from the master branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the master branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to master
- If the changes should go to the llvm-19 branch, rebase your PR onto the merge base with the llvm-19 branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/llvm-19 HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 3a02421002e895fa6d525e3a222ca2e1f702c106 0a14706530dcb90acecb81ce0da219d88baaae75
  git push --force-with-lease
  ```
