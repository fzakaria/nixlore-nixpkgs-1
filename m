From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-24.11] openh264: 2.4.1 -> 2.6.0
Date: Mon, 24 Feb 2025 10:02:59 +0000
Message-ID: <384717.c2677930325@nixpkgs.nixlore.dev>
In-Reply-To: <384717@nixpkgs.nixlore.dev>
References: <384717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384717#issuecomment-2677930325
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to staging-next-24.11, but 1 commits from the staging-24.11 branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the staging-24.11 branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to staging-24.11
- If the changes should go to the staging-next-24.11 branch, rebase your PR onto the merge base with the staging-next-24.11 branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next-24.11 HEAD) $(git merge-base upstream/staging-24.11 HEAD)
  git rebase --onto a29d15ed8a864fc5ddc464f6f827251c168bb401 f01f0b04d5d825929ca667db018491eef66e16f2
  git push --force-with-lease
  ```
