From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: fix redefinition of skb_vlan_eth_hdr
Date: Thu, 28 Dec 2023 19:17:18 +0000
Message-ID: <277369.c1871430887@nixpkgs.nixlore.dev>
In-Reply-To: <277369@nixpkgs.nixlore.dev>
References: <277369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277369#issuecomment-1871430887
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
no oauth token found for github.com
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 26, done.
remote: Counting objects: 100% (18/18), done.
remote: Compressing objects: 100% (4/4), done.
remote: Total 26 (delta 14), reused 14 (delta 14), pack-reused 8
Unpacking objects: 100% (26/26), 5.50 KiB | 351.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   599a7191c24a..49ea99d32b37  master     -> refs/nixpkgs-review/0
$ git worktree add /home/tom/.cache/nixpkgs-review/rev-703e8c433ebe0aecd511be7800832713a4c20675/nixpkgs 49ea99d32b37a19cd9f5c3490a3f24aecd19d304
Preparing worktree (detached HEAD 49ea99d32b37)
Updating files: 100% (38705/38705), done.
HEAD is now at 49ea99d32b37 Merge pull request #277132 from msfjarvis/hs/android-studio
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/tom/.cache/nixpkgs-review/rev-703e8c433ebe0aecd511be7800832713a4c20675/nixpkgs nixpkgs-overlays=/run/user/1000/tmpg8elno8j -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 703e8c433ebe0aecd511be7800832713a4c20675
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/tom/.cache/nixpkgs-review/rev-703e8c433ebe0aecd511be7800832713a4c20675/nixpkgs nixpkgs-overlays=/run/user/1000/tmpg8elno8j -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
23 packages updated:
batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv batman-adv

$ nix build --nix-path nixpkgs=/home/tom/.cache/nixpkgs-review/rev-703e8c433ebe0aecd511be7800832713a4c20675/nixpkgs nixpkgs-overlays=/run/user/1000/tmpg8elno8j --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/tom/.cache/nixpkgs-review/rev-703e8c433ebe0aecd511be7800832713a4c20675/build.nix
error: builder for '/nix/store/2488wbsl9shba7l3d69ppgn59kbhicjk-linux-config-6.5.13-bcachefs-unstable-2023-06-28.drv' failed with exit code 1;
       last 10 log lines:
       > patching file fs/bcachefs/varint.h
       > patching file fs/bcachefs/vstructs.h
       > patching file fs/bcachefs/xattr.c
       > patching file fs/bcachefs/xattr.h
       > patching file include/linux/closure.h
       > patching file include/linux/mean_and_variance.h
       > patching file include/linux/nodemask_types.h
       > patching file lib/closure.c
       > patching file lib/math/mean_and_variance.c
       > patching file lib/math/mean_and_variance_test.c
       For full logs, run 'nix-store -l /nix/store/2488wbsl9shba7l3d69ppgn59kbhicjk-linux-config-6.5.13-bcachefs-unstable-2023-06-28.drv'.
error: 1 dependencies of derivation '/nix/store/qbfb349m96c06s8fbkk973ay2ca97abn-linux-6.5.13-bcachefs-unstable-2023-06-28.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xwqlxrjvcrq68kqbq2fz4xh0rvm6lmg6-batman-adv-2023.3-6.5.13-bcachefs-unstable-2023-06-28.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lsfm44iddh8czqb9lmkb844236g29nw8-review-shell.drv' failed to build
1 package failed to build:
linuxKernel.packages.linux_testing_bcachefs.batman_adv

20 packages built:
linuxKernel.packages.linux_4_19.batman_adv linuxKernel.packages.linux_4_19_hardened.batman_adv linuxKernel.packages.linux_5_10.batman_adv linuxKernel.packages.linux_5_10_hardened.batman_adv linuxKernel.packages.linux_5_15.batman_adv linuxKernel.packages.linux_5_15_hardened.batman_adv linuxKernel.packages.linux_5_4.batman_adv linuxKernel.packages.linux_5_4_hardened.batman_adv linuxKernel.packages.linux_6_1.batman_adv linuxKernel.packages.linux_hardened.batman_adv linuxKernel.packages.linux_6_5.batman_adv linuxKernel.packages.linux_6_5_hardened.batman_adv linuxKernel.packages.linux_6_6.batman_adv linuxKernel.packages.linux_6_6_hardened.batman_adv linuxKernel.packages.linux_latest_libre.batman_adv linuxKernel.packages.linux_libre.batman_adv linuxKernel.packages.linux_lqx.batman_adv linuxKernel.packages.linux_xanmod.batman_adv linuxKernel.packages.linux_xanmod_latest.batman_adv linuxKernel.packages.linux_zen.batman_adv

error: build log of '/nix/store/xwqlxrjvcrq68kqbq2fz4xh0rvm6lmg6-batman-adv-2023.3-6.5.13-bcachefs-unstable-2023-06-28.drv^*' is not available
error: build log of '/nix/store/ajxml3p5rmisra0qhq5n8pqj1al3y105-batman-adv-2023.3-6.5.13-bcachefs-unstable-2023-06-28' is not available
$ /nix/store/ggza64x1frk77rcyzlpc3nwwp5v726vf-nix-2.17.0/bin/nix-shell /home/tom/.cache/nixpkgs-review/rev-703e8c433ebe0aecd511be7800832713a4c20675/shell.nix --nix-path nixpkgs=/home/tom/.cache/nixpkgs-review/rev-703e8c433ebe0aecd511be7800832713a4c20675/nixpkgs nixpkgs-overlays=/run/user/1000/tmpg8elno8j
```
