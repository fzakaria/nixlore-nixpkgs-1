From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 17:28:31 +0000
Message-ID: <336261.c2394204189@nixpkgs.nixlore.dev>
In-Reply-To: <336261@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#issuecomment-2394204189
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also successfully tested it locally on the latest mass ping (https://github.com/NixOS/nixpkgs/pull/346433), seems to work!

```
$ nix-build ci -A requestReviews
$ result/bin/request-reviews.sh NixOS/nixpkgs 346433 .github/CODEOWNERS
[...]
The PR's base branch is set to master, but 5462 commits from the release-24.05 branch are included.
Make sure you know the right base branch for your changes: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions, then:
- If the changes should go to the release-24.05 branch instead, change the base branch accordingly:
  https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request
- If the changes should go to the master branch, rebase your PR onto merge base with the release-24.05 branch:
  git rebase --onto 0b49ef697b3e5cff1e6f18033de2b422e2fe1f43 6ec4e82869520bdc9ec93e9582e800182f6deb9c && git push --force-with-lease
```
