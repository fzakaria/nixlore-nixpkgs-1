From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.linux_6_10.nvidia_x11_legacy390: compatible with kernel <= 6.10
Date: Sun, 25 Aug 2024 19:54:09 +0000
Message-ID: <337062.c2308972684@nixpkgs.nixlore.dev>
In-Reply-To: <337062@nixpkgs.nixlore.dev>
References: <337062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337062#issuecomment-2308972684
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passed:
```
❯ NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs#nixpkgs-review -- pr --checkout commit 337062 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --eval local
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/337062/head:refs/nixpkgs-review/1
remote: Enumerating objects: 1526, done.
remote: Counting objects: 100% (1340/1340), done.
remote: Compressing objects: 100% (532/532), done.
remote: Total 1526 (delta 1032), reused 990 (delta 783), pack-reused 186 (from 1)
Receiving objects: 100% (1526/1526), 2.00 MiB | 7.56 MiB/s, done.
Resolving deltas: 100% (1057/1057), completed with 217 local objects.
From https://github.com/NixOS/nixpkgs
   54bb59c4041b..2b97f5f5bb51  master                -> refs/nixpkgs-review/0
 + 6d34f8cdc87f...55450445592d refs/pull/337062/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/pol/.cache/nixpkgs-review/pr-337062/nixpkgs eb0e6df0cdd2641ec0651cd9802ff4cff3b3e915
Preparing worktree (detached HEAD eb0e6df0cdd2)
Updating files: 100% (42902/42902), done.
HEAD is now at eb0e6df0cdd2 Merge pull request #336860 from r-ryantm/auto-update/resources
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/pol/.cache/nixpkgs-review/pr-337062/nixpkgs nixpkgs-overlays=/tmp/tmpryw4j5el -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 55450445592d7369720c94fbe18c7f809b82ce8f
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/pol/.cache/nixpkgs-review/pr-337062/nixpkgs nixpkgs-overlays=/tmp/tmpryw4j5el -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
21 packages updated:
nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11 nvidia-x11

$ nix build --file /nix/store/s5dnqifxhlqrd8zicabxswwdgjlhplvq-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/pol/.cache/nixpkgs-review/pr-337062/nixpkgs nixpkgs-overlays=/tmp/tmpryw4j5el' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/pol/.cache/nixpkgs-review/pr-337062/nixpkgs --argstr nixpkgs-config-path /tmp/tmp129cio38.nix --argstr attrs-path /home/pol/.cache/nixpkgs-review/pr-337062/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/337062

38 packages built:
linuxKernel.packages.linux_4_19.nvidia_x11_legacy390 linuxKernel.packages.linux_4_19.nvidia_x11_legacy390.bin linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy390 linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy390.bin linuxKernel.packages.linux_5_10.nvidia_x11_legacy390 linuxKernel.packages.linux_5_10.nvidia_x11_legacy390.bin linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy390 linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy390.bin linuxKernel.packages.linux_5_15.nvidia_x11_legacy390 linuxKernel.packages.linux_5_15.nvidia_x11_legacy390.bin linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy390 linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy390.bin linuxKernel.packages.linux_5_4.nvidia_x11_legacy390 linuxKernel.packages.linux_5_4.nvidia_x11_legacy390.bin linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390 linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390.bin linuxKernel.packages.linux_6_1.nvidia_x11_legacy390 linuxKernel.packages.linux_6_1.nvidia_x11_legacy390.bin linuxKernel.packages.linux_6_10.nvidia_x11_legacy390 linuxKernel.packages.linux_6_10.nvidia_x11_legacy390.bin linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy390 linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy390.bin linuxKernel.packages.linux_6_6.nvidia_x11_legacy390 linuxKernel.packages.linux_6_6.nvidia_x11_legacy390.bin linuxKernel.packages.linux_hardened.nvidia_x11_legacy390 linuxKernel.packages.linux_hardened.nvidia_x11_legacy390.bin linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy390 linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy390.bin linuxKernel.packages.linux_libre.nvidia_x11_legacy390 linuxKernel.packages.linux_libre.nvidia_x11_legacy390.bin linuxKernel.packages.linux_lqx.nvidia_x11_legacy390 linuxKernel.packages.linux_lqx.nvidia_x11_legacy390.bin linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390 linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390.bin linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390 linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390.bin linuxKernel.packages.linux_zen.nvidia_x11_legacy390 linuxKernel.packages.linux_zen.nvidia_x11_legacy390.bin

$ /nix/store/hvkjjva2knprwmqaa989wrxhlw3zc19v-nix-2.18.5/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/pol/.cache/nixpkgs-review/pr-337062/nixpkgs --argstr nixpkgs-config-path /tmp/tmp129cio38.nix --argstr attrs-path /home/pol/.cache/nixpkgs-review/pr-337062/attrs.nix --nix-path 'nixpkgs=/home/pol/.cache/nixpkgs-review/pr-337062/nixpkgs nixpkgs-overlays=/tmp/tmpryw4j5el' /nix/store/s5dnqifxhlqrd8zicabxswwdgjlhplvq-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-337062]$
```
