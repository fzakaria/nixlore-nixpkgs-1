From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {ecwolf,lzwolf}: fix build with gcc-14, cleanup
Date: Thu, 26 Dec 2024 16:10:51 +0000
Message-ID: <368178.r2523320814@nixpkgs.nixlore.dev>
In-Reply-To: <368178@nixpkgs.nixlore.dev>
References: <368178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368178#pullrequestreview-2523320814
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR mostly looks good to me. I tried building `ecwolf` without the changes in this PR, and it failed. The changes in this commit fix that failure which is good. (I didn’t test `lzwolf`, though).

I only really have two critiques:

- “ecwolf: use finalAttrs” does more than just switch to using `finalAttrs`. It also switches from using `rev = <tag-name>;` to `rev = "refs/tags/<tag-name>;`.
- [`CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/1557114798a3951db0794379f26b68a5fdf68b12/CONTRIBUTING.md#writing-good-commit-messages)

    > In addition to writing properly formatted commit messages, it's important to include relevant information so other developers can later understand *why* a change was made. While this information usually can be found by digging code, mailing list/Discourse archives, pull request discussions or upstream changes, it may require a lot of work.

    I think that the “fix build with gcc-14” commits are self-explanitory, and I think that the commit message for “ecwolf: don't use pname in fetchFromBitbucket” does a good job at explaining why the change was made. I think that the other commits should have longer commit messages that explain why the changes were made.

I created [a branch named `dev/fix-ecwolf-suggestions`](https://github.com/Jayman2000/nixpkgs-pr/tree/dev/fix-ecwolf-suggestions). In that branch, I split “ecwolf: use finalAttrs” into two separate commits, and expanded the commit messages that I felt were lacking. If you agree with my changes, then you can push the `dev/fix-ecwolf-suggestions` branch to your PR branch.
