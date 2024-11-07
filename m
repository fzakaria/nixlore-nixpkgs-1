From: "bartvdbraak" <bartvdbraak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs: add Motorcomm YT6801 out of tree kernel module
Date: Thu, 07 Nov 2024 23:53:14 +0000
Message-ID: <354347.c2463448394@nixpkgs.nixlore.dev>
In-Reply-To: <354347@nixpkgs.nixlore.dev>
References: <354347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354347#issuecomment-2463448394
X-GitHub-Login: bartvdbraak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output of `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
```
[bart@tongfang:~/.../bartvdbraak/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/bart/.cache/nixpkgs-review/rev-7af472a7823ff29db95d6bcc9b1147a6237af7f6/nixpkgs 68ed257875da2037398cc7bcf3071ee1494c52ee
Preparing worktree (detached HEAD 68ed257875da)
Updating files: 100% (44094/44094), done.
HEAD is now at 68ed257875da linuxPackages.ddcci-driver: 0.4.4 -> 0.4.5-unstable-2024-09-26 (#354241)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/bart/.cache/nixpkgs-review/rev-7af472a7823ff29db95d6bcc9b1147a6237af7f6/nixpkgs nixpkgs-overlays=/tmp/tmpqxixhmq2 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 7af472a7823ff29db95d6bcc9b1147a6237af7f6
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/bart/.cache/nixpkgs-review/rev-7af472a7823ff29db95d6bcc9b1147a6237af7f6/nixpkgs nixpkgs-overlays=/tmp/tmpqxixhmq2 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
20 packages added:
linuxKernel.packages.linux_xanmod_latest.yt6801 (init at 1.0.29) linuxKernel.packages.linux_xanmod.yt6801 (init at 1.0.29) linuxKernel.packages.linux_6_11.yt6801 (init at 1.0.29) linuxKernel.packages.linux_xanmod_stable.yt6801 (init at 1.0.29) linuxKernel.packages.linux_5_4_hardened.yt6801 (init at 1.0.29) linuxKernel.packages.linux_lqx.yt6801 (init at 1.0.29) linuxKernel.packages.linux_libre.yt6801 (init at 1.0.29) linuxKernel.packages.linux_5_15_hardened.yt6801 (init at 1.0.29) linuxKernel.packages.linux_5_15.yt6801 (init at 1.0.29) linuxKernel.packages.linux_5_4.yt6801 (init at 1.0.29) linuxKernel.packages.linux_latest_libre.yt6801 (init at 1.0.29) linuxKernel.packages.linux_zen.yt6801 (init at 1.0.29) linuxKernel.packages.linux_5_10.yt6801 (init at 1.0.29) linuxKernel.packages.linux_6_1.yt6801 (init at 1.0.29) linuxKernel.packages.linux_5_10_hardened.yt6801 (init at 1.0.29) linuxKernel.packages.linux_hardened.yt6801 (init at 1.0.29) linuxKernel.packages.linux_6_11_hardened.yt6801 (init at 1.0.29) linuxKernel.packages.linux_6_6_hardened.yt6801 (init at 1.0.29) linuxKernel.packages.linux_6_6.yt6801 (init at 1.0.29) linuxKernel.packages.linux_6_1_hardened.yt6801 (init at 1.0.29)

$ nix build --file /nix/store/izlcym2d2x85l64ihpavaqaj7dqsilsm-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path nixpkgs=/home/bart/.cache/nixpkgs-review/rev-7af472a7823ff29db95d6bcc9b1147a6237af7f6/nixpkgs nixpkgs-overlays=/tmp/tmpqxixhmq2 --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/bart/.cache/nixpkgs-review/rev-7af472a7823ff29db95d6bcc9b1147a6237af7f6/nixpkgs --argstr nixpkgs-config-path /tmp/tmpkde34pb3.nix --argstr attrs-path /home/bart/.cache/nixpkgs-review/rev-7af472a7823ff29db95d6bcc9b1147a6237af7f6/attrs.nix
1 package marked as broken and skipped:
linuxKernel.packages.linux_5_4_hardened.yt6801

17 packages built:
linuxKernel.packages.linux_5_10.yt6801 linuxKernel.packages.linux_5_10_hardened.yt6801 linuxKernel.packages.linux_5_15.yt6801 linuxKernel.packages.linux_5_15_hardened.yt6801 linuxKernel.packages.linux_5_4.yt6801 linuxKernel.packages.linux_6_1.yt6801 linuxKernel.packages.linux_6_11.yt6801 linuxKernel.packages.linux_6_11_hardened.yt6801 linuxKernel.packages.linux_6_1_hardened.yt6801 linuxKernel.packages.linux_6_6.yt6801 linuxKernel.packages.linux_hardened.yt6801 linuxKernel.packages.linux_latest_libre.yt6801 linuxKernel.packages.linux_libre.yt6801 linuxKernel.packages.linux_lqx.yt6801 linuxKernel.packages.linux_xanmod.yt6801 linuxKernel.packages.linux_xanmod_latest.yt6801 linuxKernel.packages.linux_zen.yt6801

$ /nix/store/x6b4rr799djkf8a2abwf59fadcbyasc1-nix-2.18.8/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/bart/.cache/nixpkgs-review/rev-7af472a7823ff29db95d6bcc9b1147a6237af7f6/nixpkgs --argstr nixpkgs-config-path /tmp/tmpkde34pb3.nix --argstr attrs-path /home/bart/.cache/nixpkgs-review/rev-7af472a7823ff29db95d6bcc9b1147a6237af7f6/attrs.nix --nix-path nixpkgs=/home/bart/.cache/nixpkgs-review/rev-7af472a7823ff29db95d6bcc9b1147a6237af7f6/nixpkgs nixpkgs-overlays=/tmp/tmpqxixhmq2 /nix/store/izlcym2d2x85l64ihpavaqaj7dqsilsm-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix
this path will be fetched (1.09 MiB download, 6.89 MiB unpacked):
  /nix/store/j5n790vpyjnqc9kz31s9k8limg5jbk37-bash-interactive-5.2p37
copying path '/nix/store/j5n790vpyjnqc9kz31s9k8limg5jbk37-bash-interactive-5.2p37' from 'https://cache.nixos.org'...
```
