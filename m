From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kvmfr + linux kernel 6.10
Date: Sat, 20 Jul 2024 11:24:43 +0000
Message-ID: <328643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328643
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. set:
```nix
boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
boot.extraModulePackages = with config.boot.kernelPackages; [ kvmfr ];
boot.kernelModules = [ "kvmfr" ];
```
2. `nixos-rebuild boot`

### Build log
```
sourcing setup hook '/nix/store/jdyb7l90301ri8zcipdapc0dhsfq0qli-perl-5.38.2/nix-support/setup-hook'
sourcing setup hook '/nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh'
sourcing setup hook '/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh'
sourcing setup hook '/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh'
sourcing setup hook '/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh'
sourcing setup hook '/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh'
sourcing setup hook '/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh'
sourcing setup hook '/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh'
sourcing setup hook '/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh'
sourcing setup hook '/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh'
sourcing setup hook '/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh'
sourcing setup hook '/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh'
sourcing setup hook '/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh'
sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
sourcing setup hook '/nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42/nix-support/setup-hook'
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/a6g5bkbvzbly7r5kgs6xz2xs8dvr9xj9-pahole-1.26
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/jdyb7l90301ri8zcipdapc0dhsfq0qli-perl-5.38.2
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/ippzvikxgn3pkjf4qbi2ih0x8j51xb58-elfutils-0.191-dev
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/milqdwhb8i8wqyi3j8zlxyl3ygv9w0pq-elfutils-0.191-bin
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/n2hiz47k0zm9a4nnf19zjfcfvbgmw47z-elfutils-0.191
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/akqlpyacxfw6k2sasm5jw7g80w9bx025-hexdump-util-linux-2.39.4
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/bwd8fbdrg4nb97y3x39crr1f4lsnqi12-uname
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/v56i3cdv3zr6zljygs90gwywirhbl37n-zstd-1.5.6-dev
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/w6ggciw9mj6r6w332dclhibwmyyv1v67-zstd-1.5.6-bin
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/c8wv624pj273mx39q1qb7ciqvrfm64d0-zstd-1.5.6
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0
calling 'envBuildBuildHook' function hook 'addPerlLibPath' /nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/a6g5bkbvzbly7r5kgs6xz2xs8dvr9xj9-pahole-1.26
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/jdyb7l90301ri8zcipdapc0dhsfq0qli-perl-5.38.2
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/ippzvikxgn3pkjf4qbi2ih0x8j51xb58-elfutils-0.191-dev
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/milqdwhb8i8wqyi3j8zlxyl3ygv9w0pq-elfutils-0.191-bin
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/n2hiz47k0zm9a4nnf19zjfcfvbgmw47z-elfutils-0.191
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/akqlpyacxfw6k2sasm5jw7g80w9bx025-hexdump-util-linux-2.39.4
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/bwd8fbdrg4nb97y3x39crr1f4lsnqi12-uname
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/v56i3cdv3zr6zljygs90gwywirhbl37n-zstd-1.5.6-dev
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/w6ggciw9mj6r6w332dclhibwmyyv1v67-zstd-1.5.6-bin
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/c8wv624pj273mx39q1qb7ciqvrfm64d0-zstd-1.5.6
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0
calling 'envBuildHostHook' function hook 'addPerlLibPath' /nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/a6g5bkbvzbly7r5kgs6xz2xs8dvr9xj9-pahole-1.26
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/jdyb7l90301ri8zcipdapc0dhsfq0qli-perl-5.38.2
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/ippzvikxgn3pkjf4qbi2ih0x8j51xb58-elfutils-0.191-dev
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/milqdwhb8i8wqyi3j8zlxyl3ygv9w0pq-elfutils-0.191-bin
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/n2hiz47k0zm9a4nnf19zjfcfvbgmw47z-elfutils-0.191
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/akqlpyacxfw6k2sasm5jw7g80w9bx025-hexdump-util-linux-2.39.4
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/bwd8fbdrg4nb97y3x39crr1f4lsnqi12-uname
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/v56i3cdv3zr6zljygs90gwywirhbl37n-zstd-1.5.6-dev
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/w6ggciw9mj6r6w332dclhibwmyyv1v67-zstd-1.5.6-bin
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/c8wv624pj273mx39q1qb7ciqvrfm64d0-zstd-1.5.6
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0
calling 'envBuildTargetHook' function hook 'addPerlLibPath' /nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/a6g5bkbvzbly7r5kgs6xz2xs8dvr9xj9-pahole-1.26
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/a6g5bkbvzbly7r5kgs6xz2xs8dvr9xj9-pahole-1.26
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/jdyb7l90301ri8zcipdapc0dhsfq0qli-perl-5.38.2
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jdyb7l90301ri8zcipdapc0dhsfq0qli-perl-5.38.2
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/ippzvikxgn3pkjf4qbi2ih0x8j51xb58-elfutils-0.191-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ippzvikxgn3pkjf4qbi2ih0x8j51xb58-elfutils-0.191-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/milqdwhb8i8wqyi3j8zlxyl3ygv9w0pq-elfutils-0.191-bin
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/milqdwhb8i8wqyi3j8zlxyl3ygv9w0pq-elfutils-0.191-bin
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/n2hiz47k0zm9a4nnf19zjfcfvbgmw47z-elfutils-0.191
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/n2hiz47k0zm9a4nnf19zjfcfvbgmw47z-elfutils-0.191
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/akqlpyacxfw6k2sasm5jw7g80w9bx025-hexdump-util-linux-2.39.4
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/akqlpyacxfw6k2sasm5jw7g80w9bx025-hexdump-util-linux-2.39.4
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/bwd8fbdrg4nb97y3x39crr1f4lsnqi12-uname
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/bwd8fbdrg4nb97y3x39crr1f4lsnqi12-uname
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/v56i3cdv3zr6zljygs90gwywirhbl37n-zstd-1.5.6-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/v56i3cdv3zr6zljygs90gwywirhbl37n-zstd-1.5.6-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/w6ggciw9mj6r6w332dclhibwmyyv1v67-zstd-1.5.6-bin
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/w6ggciw9mj6r6w332dclhibwmyyv1v67-zstd-1.5.6-bin
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/c8wv624pj273mx39q1qb7ciqvrfm64d0-zstd-1.5.6
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/c8wv624pj273mx39q1qb7ciqvrfm64d0-zstd-1.5.6
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/a6g5bkbvzbly7r5kgs6xz2xs8dvr9xj9-pahole-1.26
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/a6g5bkbvzbly7r5kgs6xz2xs8dvr9xj9-pahole-1.26
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/jdyb7l90301ri8zcipdapc0dhsfq0qli-perl-5.38.2
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jdyb7l90301ri8zcipdapc0dhsfq0qli-perl-5.38.2
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/533ikgdlff50xfypjnafb750kql0wsyn-libxcrypt-4.4.36
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/ippzvikxgn3pkjf4qbi2ih0x8j51xb58-elfutils-0.191-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ippzvikxgn3pkjf4qbi2ih0x8j51xb58-elfutils-0.191-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/milqdwhb8i8wqyi3j8zlxyl3ygv9w0pq-elfutils-0.191-bin
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/milqdwhb8i8wqyi3j8zlxyl3ygv9w0pq-elfutils-0.191-bin
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/n2hiz47k0zm9a4nnf19zjfcfvbgmw47z-elfutils-0.191
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/n2hiz47k0zm9a4nnf19zjfcfvbgmw47z-elfutils-0.191
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/akqlpyacxfw6k2sasm5jw7g80w9bx025-hexdump-util-linux-2.39.4
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/akqlpyacxfw6k2sasm5jw7g80w9bx025-hexdump-util-linux-2.39.4
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/bwd8fbdrg4nb97y3x39crr1f4lsnqi12-uname
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/bwd8fbdrg4nb97y3x39crr1f4lsnqi12-uname
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/v56i3cdv3zr6zljygs90gwywirhbl37n-zstd-1.5.6-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/v56i3cdv3zr6zljygs90gwywirhbl37n-zstd-1.5.6-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/w6ggciw9mj6r6w332dclhibwmyyv1v67-zstd-1.5.6-bin
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/w6ggciw9mj6r6w332dclhibwmyyv1v67-zstd-1.5.6-bin
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/c8wv624pj273mx39q1qb7ciqvrfm64d0-zstd-1.5.6
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/c8wv624pj273mx39q1qb7ciqvrfm64d0-zstd-1.5.6
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/gxa54xkyx9482zac5q1nkjwgbjph1cq9-source
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/gxa54xkyx9482zac5q1nkjwgbjph1cq9-source
source root is source/module
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
calling 'preConfigure' function hook '_multioutConfig'
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: SHELL=/nix/store/m101dg80ngyjdb02g6jwy80sr7kzj26g-bash-5.2p26/bin/bash KVER=6.10.0 KDIR=/nix/store/hlhp0pprnyq96npl2k1b5z9iy2xc4c9q-linux-6.10-dev/lib/modules/6.10.0/build
make -C /nix/store/hlhp0pprnyq96npl2k1b5z9iy2xc4c9q-linux-6.10-dev/lib/modules/6.10.0/build M=/build/source/module modules
make[1]: Entering directory '/nix/store/hlhp0pprnyq96npl2k1b5z9iy2xc4c9q-linux-6.10-dev/lib/modules/6.10.0/build'
  CC [M]  /build/source/module/kvmfr.o
[01m[K/build/source/module/kvmfr.c:[m[K In function '[01m[Kmmap_kvmfrbuf[m[K':
[01m[K/build/source/module/kvmfr.c:167:14:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kremap_vmalloc_range[m[K'; did you mean '[01m[Kida_alloc_range[m[K'? [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration]8;;[m[K]
  167 |       return [01;31m[Kremap_vmalloc_range[m[K(vma, kbuf->kdev->addr + kbuf->offset,
      |              [01;31m[K^~~~~~~~~~~~~~~~~~~[m[K
      |              [32m[Kida_alloc_range[m[K
[01m[K/build/source/module/kvmfr.c:[m[K In function '[01m[Kcreate_static_device_unlocked[m[K':
[01m[K/build/source/module/kvmfr.c:508:16:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kvmalloc_user[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration]8;;[m[K]
  508 |   kdev->addr = [01;31m[Kvmalloc_user[m[K(kdev->size);
      |                [01;31m[K^~~~~~~~~~~~[m[K
[01m[K/build/source/module/kvmfr.c:508:14:[m[K [01;35m[Kwarning: [m[Kassignment to '[01m[Kvoid *[m[K' from '[01m[Kint[m[K' makes pointer from integer without a cast [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion]8;;[m[K]
  508 |   kdev->addr [01;35m[K=[m[K vmalloc_user(kdev->size);
      |              [01;35m[K^[m[K
[01m[K/build/source/module/kvmfr.c:533:3:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Kvfree[m[K'; did you mean '[01m[Kkvfree[m[K'? [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration]8;;[m[K]
  533 |   [01;31m[Kvfree[m[K(kdev->addr);
      |   [01;31m[K^~~~~[m[K
      |   [32m[Kkvfree[m[K
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/hlhp0pprnyq96npl2k1b5z9iy2xc4c9q-linux-6.10-dev/lib/modules/6.10.0/source/scripts/Makefile.build:244: /build/source/module/kvmfr.o] Error 1
make[2]: *** [/nix/store/hlhp0pprnyq96npl2k1b5z9iy2xc4c9q-linux-6.10-dev/lib/modules/6.10.0/source/Makefile:1934: /build/source/module] Error 2
make[1]: *** [/nix/store/hlhp0pprnyq96npl2k1b5z9iy2xc4c9q-linux-6.10-dev/lib/modules/6.10.0/source/Makefile:240: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/hlhp0pprnyq96npl2k1b5z9iy2xc4c9q-linux-6.10-dev/lib/modules/6.10.0/build'
make: *** [Makefile:7: all] Error 2

```
### Additional context

With kernel 6.9 it still works

### Notify maintainers

@j-brn

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.9, NixOS, 24.11 (Vicuna), 24.11.20240712.7e7c39e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.0pre20240709_142e566a`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/qmh8bas1qni03drm0lnjas2azh7h87cn-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328643
