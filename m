From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Mon, 27 Jan 2025 19:08:25 +0000
Message-ID: <282798.c2616669324@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2616669324
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way: merging into a PR branch is not recommended. You should have rebased on top of the revision you want, instead of merging.

Since this PR doesn't depend on anything that's currently in staging, I think you should rebase onto the common merge base between master and staging.
(FYI the common merge base is currently rev `fa9a43a8d9c6bc8672910d7d73da0e512b0df118`)

This way it's easier to test the changes, because you don't have to rebuild everything that's in staging.

Here's a way you could do it:
- undo merge with `git reset HEAD~ --hard`
- run `git rebase fa9a43a8d9c6bc8672910d7d73da0e512b0df118`
- fix conflict, just like the merge conflict
- `git add` the fixed conflicting files and run `git rebase --continue`
- when you're done and checked that the commits are correct, you can do `git push --force`
