From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune3d: init at 1.0.0
Date: Sun, 11 Feb 2024 12:10:44 +0000
Message-ID: <276931.c1937660112@nixpkgs.nixlore.dev>
In-Reply-To: <276931@nixpkgs.nixlore.dev>
References: <276931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276931#issuecomment-1937660112
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still builds on latest master.

```
jue@baxxter ~/P/nixpkgs (master)> nix run 'nixpkgs#nixpkgs-review' pr 276931
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/276931/head:refs/nixpkgs-review/1
remote: Enumerating objects: 50694, done.
remote: Counting objects: 100% (15884/15884), done.
remote: Compressing objects: 100% (261/261), done.
remote: Total 50694 (delta 15712), reused 15729 (delta 15609), pack-reused 34810
Receiving objects: 100% (50694/50694), 29.67 MiB | 9.86 MiB/s, done.
Resolving deltas: 100% (35975/35975), completed with 4730 local objects.
From https://github.com/NixOS/nixpkgs
   0e148322b344..9002908215ae  master                -> refs/nixpkgs-review/0
 + 3315bf8fbb80...85fe7c5226ca refs/pull/276931/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/jue/.cache/nixpkgs-review/pr-276931-1/nixpkgs 9002908215ae609210c2168494b387ff5728220a
Preparing worktree (detached HEAD 9002908215ae)
Updating files: 100% (39442/39442), done.
HEAD is now at 9002908215ae Merge pull request #285047 from Aleksanaa/tootle
$ git merge --no-commit --no-ff 85fe7c5226ca94d635596bf62f3c8cda70bfb12f
Automatic merge went well; stopped before committing as requested
$ nix build --nix-path nixpkgs=/home/jue/.cache/nixpkgs-review/pr-276931-1/nixpkgs nixpkgs-overlays=/tmp/tmp_d0fkj21 --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/jue/.cache/nixpkgs-review/pr-276931-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/276931

1 package built:
dune3d
```
