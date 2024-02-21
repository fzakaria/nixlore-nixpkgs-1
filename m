From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsproxy: 0.54.0 -> 0.65.2
Date: Wed, 21 Feb 2024 09:44:36 +0000
Message-ID: <287998.c1956259033@nixpkgs.nixlore.dev>
In-Reply-To: <287998@nixpkgs.nixlore.dev>
References: <287998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287998#issuecomment-1956259033
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have worked:
```
❯ nixpkgs-review pr 287998
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/287998/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
 * [new branch]                master                -> refs/nixpkgs-review/0
 * [new ref]                   refs/pull/287998/head -> refs/nixpkgs-review/1
$ git worktree add /home/dtc/.cache/nixpkgs-review/pr-287998/nixpkgs fcc8a48e119129c37af24036986957b47b743447
Preparing worktree (detached HEAD fcc8a48e119)
remote: Enumerating objects: 46, done.
remote: Counting objects: 100% (41/41), done.
remote: Compressing objects: 100% (39/39), done.
remote: Total 46 (delta 4), reused 24 (delta 2), pack-reused 5
Receiving objects: 100% (46/46), 622.12 KiB | 2.88 MiB/s, done.
Resolving deltas: 100% (4/4), done.
Updating files: 100% (39630/39630), done.
HEAD is now at fcc8a48e1191 Merge pull request #290291 from anmonteiro/anmonteiro/fix-logs-override
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/dtc/.cache/nixpkgs-review/pr-287998/nixpkgs nixpkgs-overlays=/tmp/tmpp9gp0auf -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 51c53b4aa2fba27d49aac33dfe73503da96483a8
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/dtc/.cache/nixpkgs-review/pr-287998/nixpkgs nixpkgs-overlays=/tmp/tmpp9gp0auf -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package updated:
dnsproxy (0.54.0 → 0.64.1)

$ nix build --nix-path nixpkgs=/home/dtc/.cache/nixpkgs-review/pr-287998/nixpkgs nixpkgs-overlays=/tmp/tmpp9gp0auf --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/dtc/.cache/nixpkgs-review/pr-287998/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/287998

1 package built:
dnsproxy

$ /nix/store/j7nl2pj606d8ld5818hw3z3fbz00sdc5-nix-2.18.1/bin/nix-shell /home/dtc/.cache/nixpkgs-review/pr-287998/shell.nix --nix-path nixpkgs=/home/dtc/.cache/nixpkgs-review/pr-287998/nixpkgs nixpkgs-overlays=/tmp/tmpp9gp0auf
```
PS: If you want to, I don't mind being a co-maintainer of this package.
