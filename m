From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: node_modules fix, cache location fix
Date: Wed, 25 Jun 2025 14:50:54 +0000
Message-ID: <419893.c3005083862@nixpkgs.nixlore.dev>
In-Reply-To: <419893@nixpkgs.nixlore.dev>
References: <419893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419893#issuecomment-3005083862
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still dying with the following locally, but I think that's a me problem. If the automated checks come back green I think we're good:
```
$ nixpkgs-review pr 419893 --eval local --post-result
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs --depth=1 master:refs/nixpkgs-review/0 pull/419893/merge:refs/nixpkgs-review/1
remote: Enumerating objects: 19, done.
remote: Counting objects: 100% (18/18), done.
remote: Compressing objects: 100% (7/7), done.
remote: Total 7 (delta 6), reused 1 (delta 0), pack-reused 0 (from 0)
Unpacking objects: 100% (7/7), 1.25 KiB | 183.00 KiB/s, done.
$ git worktree add /Users/wcohen/.cache/nixpkgs-review/pr-419893-3/nixpkgs f5a3fe1a7355654a5b3724910ea90e8e21a65049
Preparing worktree (detached HEAD f5a3fe1a7355)
Updating files: 100% (48473/48473), done.
HEAD is now at f5a3fe1a7355 python3Packages.{kokoro, misaki}: init at 0-unstable-2025-06-16 (#417378)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/wcohen/.cache/nixpkgs-review/pr-419893-3/nixpkgs nixpkgs-overlays=/var/folders/pg/wl09ypf93rq84r1gc2g8ytsw0000gn/T/tmpu1sesdk3 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff ff35041831c9716297f233ba74a2335b07e2677c
fatal: refusing to merge unrelated histories
https://github.com/NixOS/nixpkgs/pull/419893 failed to build: Failed to merge ff35041831c9716297f233ba74a2335b07e2677c into /Users/wcohen/.cache/nixpkgs-review/pr-419893-3/nixpkgs. git merge failed with exit code 128
$ git worktree remove -f /Users/wcohen/.cache/nixpkgs-review/pr-419893-3/nixpkgs
```
