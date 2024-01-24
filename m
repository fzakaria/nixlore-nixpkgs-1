From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune3d: init at 1.0.0
Date: Wed, 24 Jan 2024 19:05:41 +0000
Message-ID: <276931.c1908750436@nixpkgs.nixlore.dev>
In-Reply-To: <276931@nixpkgs.nixlore.dev>
References: <276931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276931#issuecomment-1908750436
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dune3D builds without any problems:

```
jue@baxxter ~/P/nixpkgs (master)> nix run nixpkgs#nixpkgs-review pr 276931
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/276931/head:refs/nixpkgs-review/1
remote: Enumerating objects: 250738, done.
remote: Counting objects: 100% (43586/43586), done.
remote: Compressing objects: 100% (290/290), done.
remote: Total 250738 (delta 43429), reused 43397 (delta 43293), pack-reused 207152
Receiving objects: 100% (250738/250738), 170.81 MiB | 1.10 MiB/s, done.
Resolving deltas: 100% (170045/170045), completed with 9306 local objects.
From https://github.com/NixOS/nixpkgs
   91d118af62b1..0e148322b344  master                -> refs/nixpkgs-review/0
 + 8f5532ae2b89...3315bf8fbb80 refs/pull/276931/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/jue/.cache/nixpkgs-review/pr-276931/nixpkgs 0e148322b344eab7c8d52f6e59b0d95ba73fb62e
Preparing worktree (detached HEAD 0e148322b344)
Updating files: 100% (39206/39206), done.
HEAD is now at 0e148322b344 Merge pull request #283494 from andresilva/polkadot-v1.6.0
$ git merge --no-commit --no-ff 3315bf8fbb801019df6e44e3f94971835e412d1c
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/home/jue/.cache/nixpkgs-review/pr-276931/nixpkgs nixpkgs-overlays=/tmp/tmpbjcbtu3r --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/jue/.cache/nixpkgs-review/pr-276931/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/276931

1 package built:
dune3d
```
