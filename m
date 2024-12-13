From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hadoop: fix, hadoop: 3.4.0 -> 3.4.1
Date: Fri, 13 Dec 2024 19:26:48 +0000
Message-ID: <364992.c2542106958@nixpkgs.nixlore.dev>
In-Reply-To: <364992@nixpkgs.nixlore.dev>
References: <364992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364992#issuecomment-2542106958
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 27, done.
remote: Counting objects: 100% (21/21), done.
remote: Compressing objects: 100% (13/13), done.
remote: Total 27 (delta 9), reused 10 (delta 7), pack-reused 6 (from 1)
Unpacking objects: 100% (27/27), 33.74 KiB | 1.16 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   ba25f1601b96..3a0de0544cc4  master     -> refs/nixpkgs-review/0
$ git worktree add /home/illustris/.cache/nixpkgs-review/rev-c62ec80d1fc0cc4a665f3dca74a4d1292a8820e5/nixpkgs 3a0de0544cc4102ef06a4dee193d4f0325b530be
Preparing worktree (detached HEAD 3a0de0544cc4)
Updating files: 100% (44911/44911), done.
HEAD is now at 3a0de0544cc4 shopware-cli: 0.4.60 -> 0.4.61 (#364899)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/illustris/.cache/nixpkgs-review/rev-c62ec80d1fc0cc4a665f3dca74a4d1292a8820e5/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1934925-0/tmpk6q_g1jc -qaP --xml
--out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff c62ec80d1fc0cc4a665f3dca74a4d1292a8820e5
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/illustris/.cache/nixpkgs-review/rev-c62ec80d1fc0cc4a665f3dca74a4d1292a8820e5/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1934925-0/tmpk6q_g1jc -qaP --xml
--out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
9 packages updated:
hadoop (3.4.0 → 3.4.1) nixos-install-tools pig python3.11-dask-yarn python3.11-skein python3.12-dask-yarn python3.12-skein spark spark


$ nix build --file /nix/store/fljl402absl1lsyqd9w6cslvcxa7xs0z-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/rev-c62ec80d1fc0cc4a665f3dca74a4d1292a8820e5/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1934925-0/tmpk6q_g1jc' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/rev-c62ec80d1fc0cc4a665f3dca74a4d1292a8820e5/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-1934925-0/tmpkf_6x6bl.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/rev-c62ec80d1fc0cc4a665f3dca74a4d1292a8820e5/attrs.nix
--------- Report for 'x86_64-linux' ---------
1 package blacklisted:
nixos-install-tools

12 packages built:
hadoop pig python311Packages.dask-yarn python311Packages.dask-yarn.dist python311Packages.skein python311Packages.skein.dist python312Packages.dask-yarn python312Packages.dask-yarn.dist python312Packages.skein python312Packages.skein.dist spark spark_3_4


$ /nix/store/nmpx2d5vlypzbc62rzcbplyaygxq6kk6-nix-2.24.10/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/rev-c62ec80d1fc0cc4a665f3dca74a4d1292a8820e5/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-1934925-0/tmpkf_6x6bl.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/rev-c62ec80d1fc0cc4a665f3dca74a4d1292a8820e5/attrs.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/rev-c62ec80d1fc0cc4a665f3dca74a4d1292a8820e5/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1934925-0/tmpk6q_g1jc' /nix/store/fljl402absl1lsyqd9w6cslvcxa7xs0z-nixpkgs-review-2.12.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
```
