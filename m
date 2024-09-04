From: "alixinne" <alixinne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-branchless: fix build
Date: Wed, 04 Sep 2024 12:58:10 +0000
Message-ID: <339023.c2328958177@nixpkgs.nixlore.dev>
In-Reply-To: <339023@nixpkgs.nixlore.dev>
References: <339023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339023#issuecomment-2328958177
X-GitHub-Login: alixinne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are there tests that are not `_pty` or `_interactive` in there? These shouldn't fail.

I did run a `git bisect` the other day and it started failing with the update of Git in nixos-unstable to 2.46.0. Users seem to be reporting issues with Git 2.46.0 as well, so I'm not sure we should disable those tests indeed:
- https://github.com/arxanas/git-branchless/issues/1388
- https://github.com/arxanas/git-branchless/issues/1381

Those issues don't seem to have been traced back to Git 2.46.0 yet, but "updates to Git" are mentioned in https://github.com/arxanas/git-branchless/issues/1321#issuecomment-2125636129
