From: "bartvdbraak" <bartvdbraak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs: add Motorcomm YT6801 out of tree kernel module
Date: Fri, 08 Nov 2024 13:12:22 +0000
Message-ID: <354347.c2464721871@nixpkgs.nixlore.dev>
In-Reply-To: <354347@nixpkgs.nixlore.dev>
References: <354347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354347#issuecomment-2464721871
X-GitHub-Login: bartvdbraak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[bart@tongfang:~/.../bartvdbraak/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 1122, done.
remote: Counting objects: 100% (603/603), done.
remote: Compressing objects: 100% (66/66), done.
remote: Total 1122 (delta 565), reused 557 (delta 536), pack-reused 519 (from 1)
Receiving objects: 100% (1122/1122), 1.52 MiB | 7.18 MiB/s, done.
Resolving deltas: 100% (744/744), completed with 170 local objects.
From https://github.com/NixOS/nixpkgs
   c6f1ef99d134..14353fcbd673  master     -> refs/nixpkgs-review/0
$ git worktree add /home/bart/.cache/nixpkgs-review/rev-40612787613fff876d530fb17e7fd336e7c9897f/nixpkgs 14353fcbd673ef1045ad9517a061d69c30938263
Preparing worktree (detached HEAD 14353fcbd673)
Updating files: 100% (44107/44107), done.
HEAD is now at 14353fcbd673 python3Packages.biopython: revert update 1.83 -> 1.84 (#354437)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/bart/.cache/nixpkgs-review/rev-40612787613fff876d530fb17e7fd336e7c9897f/nixpkgs nixpkgs-overlays=/tmp/tmpklhnk6vp -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 40612787613fff876d530fb17e7fd336e7c9897f
Auto-merging pkgs/top-level/linux-kernels.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/bart/.cache/nixpkgs-review/rev-40612787613fff876d530fb17e7fd336e7c9897f/nixpkgs nixpkgs-overlays=/tmp/tmpklhnk6vp -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
20 packages added:
linuxKernel.packages.linux_libre.yt6801 (init at 1.0.29) linuxKernel.packages.linux_lqx.yt6801 (init at 1.0.29) linuxKernel.packages.linux_xanmod.yt6801 (init at 1.0.29) linuxKernel.packages.linux_xanmod_latest.yt6801 (init at 1.0.29) linuxKernel.packages.linux_xanmod_stable.yt6801 (init at 1.0.29) linuxKernel.packages.linux_zen.yt6801 (init at 1.0.29) linuxKernel.packages.linux_5_10.yt6801 (init at 1.0.29) linuxKernel.packages.linux_6_1.yt6801 (init at 1.0.29) linuxKernel.packages.linux_5_15_hardened.yt6801 (init at 1.0.29) linuxKernel.packages.linux_5_10_hardened.yt6801 (init at 1.0.29) linuxKernel.packages.linux_latest_libre.yt6801 (init at 1.0.29) linuxKernel.packages.linux_5_4_hardened.yt6801 (init at 1.0.29) linuxKernel.packages.linux_5_15.yt6801 (init at 1.0.29) linuxKernel.packages.linux_5_4.yt6801 (init at 1.0.29) linuxKernel.packages.linux_hardened.yt6801 (init at 1.0.29) linuxKernel.packages.linux_6_6_hardened.yt6801 (init at 1.0.29) linuxKernel.packages.linux_6_6.yt6801 (init at 1.0.29) linuxKernel.packages.linux_6_11.yt6801 (init at 1.0.29) linuxKernel.packages.linux_6_11_hardened.yt6801 (init at 1.0.29) linuxKernel.packages.linux_6_1_hardened.yt6801 (init at 1.0.29)

$ nix build --file /nix/store/izlcym2d2x85l64ihpavaqaj7dqsilsm-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/bart/.cache/nixpkgs-review/rev-40612787613fff876d530fb17e7fd336e7c9897f/nixpkgs nixpkgs-overlays=/tmp/tmpklhnk6vp --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/bart/.cache/nixpkgs-review/rev-40612787613fff876d530fb17e7fd336e7c9897f/nixpkgs --argstr nixpkgs-config-path /tmp/tmp4ii86n00.nix --argstr attrs-path /home/bart/.cache/nixpkgs-review/rev-40612787613fff876d530fb17e7fd336e7c9897f/attrs.nix
1 package marked as broken and skipped:
linuxKernel.packages.linux_5_4_hardened.yt6801

17 packages built:
linuxKernel.packages.linux_5_10.yt6801 linuxKernel.packages.linux_5_10_hardened.yt6801 linuxKernel.packages.linux_5_15.yt6801 linuxKernel.packages.linux_5_15_hardened.yt6801 linuxKernel.packages.linux_5_4.yt6801 linuxKernel.packages.linux_6_1.yt6801 linuxKernel.packages.linux_6_11.yt6801 linuxKernel.packages.linux_6_11_hardened.yt6801 linuxKernel.packages.linux_6_1_hardened.yt6801 linuxKernel.packages.linux_6_6.yt6801 linuxKernel.packages.linux_hardened.yt6801 linuxKernel.packages.linux_latest_libre.yt6801 linuxKernel.packages.linux_libre.yt6801 linuxKernel.packages.linux_lqx.yt6801 linuxKernel.packages.linux_xanmod.yt6801 linuxKernel.packages.linux_xanmod_latest.yt6801 linuxKernel.packages.linux_zen.yt6801

$ /nix/store/x6b4rr799djkf8a2abwf59fadcbyasc1-nix-2.18.8/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/bart/.cache/nixpkgs-review/rev-40612787613fff876d530fb17e7fd336e7c9897f/nixpkgs --argstr nixpkgs-config-path /tmp/tmp4ii86n00.nix --argstr attrs-path /home/bart/.cache/nixpkgs-review/rev-40612787613fff876d530fb17e7fd336e7c9897f/attrs.nix --nix-path nixpkgs=/home/bart/.cache/nixpkgs-review/rev-40612787613fff876d530fb17e7fd336e7c9897f/nixpkgs nixpkgs-overlays=/tmp/tmpklhnk6vp /nix/store/izlcym2d2x85l64ihpavaqaj7dqsilsm-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix
```
