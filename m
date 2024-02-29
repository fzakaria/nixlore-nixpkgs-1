From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rPackages.arrow: fix build v14.0.0.2
Date: Thu, 29 Feb 2024 00:42:44 +0000
Message-ID: <292149.c1970174022@nixpkgs.nixlore.dev>
In-Reply-To: <292149@nixpkgs.nixlore.dev>
References: <292149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292149#issuecomment-1970174022
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 276, done.
remote: Counting objects: 100% (235/235), done.
remote: Compressing objects: 100% (99/99), done.
remote: Total 276 (delta 151), reused 178 (delta 127), pack-reused 41
Receiving objects: 100% (276/276), 413.53 KiB | 8.11 MiB/s, done.
Resolving deltas: 100% (158/158), completed with 76 local objects.
From https://github.com/NixOS/nixpkgs
   3378e4ec1694..5bcb0e67ea41  master     -> refs/nixpkgs-review/0
$ git worktree add /home/spectral-cockpit/.cache/nixpkgs-review/rev-30918fcb11f4e9d099a0a3af1a34c13fe76a1ebe/nixpkgs 5bcb0e67ea412db217d707097cef69a41ee7782d
Preparing worktree (detached HEAD 5bcb0e67ea41)
Updating files: 100% (40186/40186), done.
HEAD is now at 5bcb0e67ea41 Merge pull request #292040 from r-ryantm/auto-update/python311Packages.unstructured
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/spectral-cockpit/.cache/nixpkgs-review/rev-30918fcb11f4e9d099a0a3af1a34c13fe76a1ebe/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 30918fcb11f4e9d099a0a3af1a34c13fe76a1ebe
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/spectral-cockpit/.cache/nixpkgs-review/rev-30918fcb11f4e9d099a0a3af1a34c13fe76a1ebe/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
Nothing to be built.
$ /nix/store/ywlpcc5zikgjhgcv09avzyz7p1sd0f3b-nix-2.15.1/bin/nix-shell /home/spectral-cockpit/.cache/nixpkgs-review/rev-30918fcb11f4e9d099a0a3af1a34c13fe76a1ebe/shell.nix
```
