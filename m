From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: Fix cross build for FreeBSD
Date: Sat, 02 Nov 2024 05:07:21 +0000
Message-ID: <339909.c2452870049@nixpkgs.nixlore.dev>
In-Reply-To: <339909@nixpkgs.nixlore.dev>
References: <339909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339909#issuecomment-2452870049
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to staging, but 28 commits from the master branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the master branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to master
- If the changes should go to the staging branch, rebase your PR onto the merge base with the staging branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 9e273e5e11c0808e7f345a61e791efb722e5ccbf a3a8b0fbfb8dc700982a1d4fe6078e92b8042c54
  git push --force-with-lease
  ```
