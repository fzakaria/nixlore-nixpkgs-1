From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bruno: fix css issue with patch file
Date: Wed, 10 Jul 2024 01:04:47 +0000
Message-ID: <324697.c2219277345@nixpkgs.nixlore.dev>
In-Reply-To: <324697@nixpkgs.nixlore.dev>
References: <324697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324697#issuecomment-2219277345
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following process should be applicable as far as all the git stuff goes:

When trying to bring in latest changes:
`git rebase upstream/master` This assumes that upstream is the remote name for the nixpkgs repo owned by the NixOS org. You can check this by running `git remote -v`. It should print out something similar to mine:

```
origin	git@github.com:kashw2/nixpkgs.git (fetch)
origin	git@github.com:kashw2/nixpkgs.git (push)
upstream	git@github.com:NixOS/nixpkgs.git (fetch)
upstream	git@github.com:NixOS/nixpkgs.git (push)
```

Following that you should be able to perform a force push to the current branch via `git push origin $(git branch --show-current) --force`.

This also assumes your local remote is called `origin`.

To fix the current merge commits in this PR. You can use an interactive rebase by running `git rebase -i HEAD~4`. This will provide you an interface with the commits in the branch.

You can either drop the commits you don't want by specifying `drop` instead of `pick` at the start of each commit, or you can squash them into the first commit (which would bring this PR up to date) making sure to remove the extra body of the commit when you do so it reads only: `bruno: fix css with patch file`
