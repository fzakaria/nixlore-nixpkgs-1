From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Fri, 12 Dec 2025 03:37:18 +0000
Message-ID: <387072.c3644767695@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-3644767695
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe a pre-push hook would be better than a pre-commit one for huge prs?
> 
> I am looking into this a bit more and I feel like this could also be good for formatting your commits on push. I have seen a lot of pr's with incorrect commit message style defined in pr's.

I would advocate for a pre-commit hook using `lint-staged`. This way, it is fast enough to run on one commit in a second or two, only formats changed files, but every commit is ~required to be in a valid enough (syntax is correct enough for nixfmt, is properly formatted, etc.) state.

(Why not use treefmt's cache? Because often my (and therefore, I assume, others') workflow is (1) `git worktree add`, (2) `cd` to the worktree and edit, (3) commit. Because it is treefmt's first time being run in the worktree, it takes a minute. Using lint-staged fixes this. (Edited to add: this would also make it faster for first-time-contributors, as they will not have treefmt's cache on their first run))

Since I am basically describing my setup: [here it is](https://gist.github.com/mdaniels5757/cbbdcf6b17bb051f1610b43f86012d6a). Obviously the hook would need to live somewhere else if it is included in nixpkgs.
