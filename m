From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rita: 4.8.0 -> 4.8.1
Date: Wed, 31 Jan 2024 00:43:30 +0000
Message-ID: <276207.c1918159167@nixpkgs.nixlore.dev>
In-Reply-To: <276207@nixpkgs.nixlore.dev>
References: <276207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276207#issuecomment-1918159167
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I need only to manually insert the label of backport to those two PRs.
> 
> Yes, but you have to wait until the first backport PR is merged before applying the next one.

Oh ok. This case is very clear, thank you. What I need to understand is still that "cherry-pick" in case there are a lot of PR referring to a package. Does it mean that for each of these N PRs I need to run:
```
git fetch origin release-23.11
git worktree add -d .worktree/backport-276207-to-release-23.11 origin/release-23.11
cd .worktree/backport-276207-to-release-23.11
git switch --create backport-276207-to-release-23.11
git cherry-pick -x 5ca9a64f2ea7305e54451600e4bd6d595da9cae9
```
? In the example code, `5ca9a64f2ea7305e54451600e4bd6d595da9cae9` is the latest commit ID of each PR? Also `276207` should change as well or it is the PR label of the latest merged PR of the tool package?
