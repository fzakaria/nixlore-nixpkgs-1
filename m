From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: refactor to support finalAttrs pattern
Date: Tue, 14 Jan 2025 20:50:40 +0000
Message-ID: <354999.c2591077645@nixpkgs.nixlore.dev>
In-Reply-To: <354999@nixpkgs.nixlore.dev>
References: <354999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354999#issuecomment-2591077645
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> finalAttrs pattern with 0 rebuilds can target master while the overridability commit can't. Guess that won't be happening.

I'm not sure why you believe this. PRs to `master` are definitely allowed to cause rebuilds, even lots of rebuilds. Here's a PR that caused 5001+ Linux rebuilds (the same amount as this PR) that was merged an hour ago: https://github.com/NixOS/nixpkgs/pull/373784

Check the closed PRs for many, many more examples: https://github.com/NixOS/nixpkgs/issues?q=label%3A%2210.rebuild-linux%3A+5001%2B%22+is%3Aclosed

The [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) says that sometimes PRs with too many rebuilds should target a different branch, but gives no specific guidance for how many rebuilds that is:

> From time to time, changes between branches must be rebased, for example, if the number of new rebuilds they would cause is too large for the target branch.

We should assume that it's on a case-by-case basis, and that 5001+ rebuilds is _definitely_ not too many.
