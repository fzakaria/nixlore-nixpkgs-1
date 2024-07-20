From: "tko" <tko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: volk
Date: Sat, 20 Jul 2024 18:53:01 +0000
Message-ID: <328717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328717
X-GitHub-Login: tko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `volk` (on `aarch64-darwin` ?)

### Build log

Bit of noise first
<pre>
sourcing setup hook '/nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6/nix-support/setup-hook'
sourcing setup hook '/nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4/nix-support/setup-hook'
sourcing setup hook '/nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0/nix-support/setup-hook'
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
sourcing setup hook '/nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6/nix-support/setup-hook'
sourcing setup hook '/nix/store/a2wi2mmlljl9xnhxrmy40zp9dcl72546-cctools-binutils-darwin-wrapper-973.0.1/nix-support/setup-hook'
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/py9f8fg7mxxxizirwvjd494947r7ihcx-python3.12-mako-1.3.5
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/q2l7dkbmzsc2i2p9vq2anpp1bfx78kcv-python3.12-markupsafe-2.1.5
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/a2wi2mmlljl9xnhxrmy40zp9dcl72546-cctools-binutils-darwin-wrapper-973.0.1
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/8ndzc47v53lrb6fgs3npib32pn8lgkh1-libcxx-16.0.6-dev
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/6x8f9c0qk65l0wjmyj683ylyh63fjl27-libcxx-16.0.6
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/pcxbfrc8k0s9h1rxmg1n0384hdba8jc3-compiler-rt-libc-16.0.6-dev
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/s39ipwn3nmkpqvh5q0glk6rbrf35b48b-compiler-rt-libc-16.0.6
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/lybzq28v1ay0zac24hp0pw38s76ijvsj-libobjc-11.0.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/py9f8fg7mxxxizirwvjd494947r7ihcx-python3.12-mako-1.3.5
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/q2l7dkbmzsc2i2p9vq2anpp1bfx78kcv-python3.12-markupsafe-2.1.5
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/a2wi2mmlljl9xnhxrmy40zp9dcl72546-cctools-binutils-darwin-wrapper-973.0.1
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/8ndzc47v53lrb6fgs3npib32pn8lgkh1-libcxx-16.0.6-dev
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/6x8f9c0qk65l0wjmyj683ylyh63fjl27-libcxx-16.0.6
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/pcxbfrc8k0s9h1rxmg1n0384hdba8jc3-compiler-rt-libc-16.0.6-dev
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/s39ipwn3nmkpqvh5q0glk6rbrf35b48b-compiler-rt-libc-16.0.6
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/lybzq28v1ay0zac24hp0pw38s76ijvsj-libobjc-11.0.0
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/py9f8fg7mxxxizirwvjd494947r7ihcx-python3.12-mako-1.3.5
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/q2l7dkbmzsc2i2p9vq2anpp1bfx78kcv-python3.12-markupsafe-2.1.5
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/a2wi2mmlljl9xnhxrmy40zp9dcl72546-cctools-binutils-darwin-wrapper-973.0.1
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/8ndzc47v53lrb6fgs3npib32pn8lgkh1-libcxx-16.0.6-dev
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/6x8f9c0qk65l0wjmyj683ylyh63fjl27-libcxx-16.0.6
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/pcxbfrc8k0s9h1rxmg1n0384hdba8jc3-compiler-rt-libc-16.0.6-dev
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/s39ipwn3nmkpqvh5q0glk6rbrf35b48b-compiler-rt-libc-16.0.6
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/lybzq28v1ay0zac24hp0pw38s76ijvsj-libobjc-11.0.0
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/py9f8fg7mxxxizirwvjd494947r7ihcx-python3.12-mako-1.3.5
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/py9f8fg7mxxxizirwvjd494947r7ihcx-python3.12-mako-1.3.5
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/py9f8fg7mxxxizirwvjd494947r7ihcx-python3.12-mako-1.3.5
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/py9f8fg7mxxxizirwvjd494947r7ihcx-python3.12-mako-1.3.5
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/q2l7dkbmzsc2i2p9vq2anpp1bfx78kcv-python3.12-markupsafe-2.1.5
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/q2l7dkbmzsc2i2p9vq2anpp1bfx78kcv-python3.12-markupsafe-2.1.5
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/q2l7dkbmzsc2i2p9vq2anpp1bfx78kcv-python3.12-markupsafe-2.1.5
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/q2l7dkbmzsc2i2p9vq2anpp1bfx78kcv-python3.12-markupsafe-2.1.5
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/a2wi2mmlljl9xnhxrmy40zp9dcl72546-cctools-binutils-darwin-wrapper-973.0.1
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/a2wi2mmlljl9xnhxrmy40zp9dcl72546-cctools-binutils-darwin-wrapper-973.0.1
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/a2wi2mmlljl9xnhxrmy40zp9dcl72546-cctools-binutils-darwin-wrapper-973.0.1
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/a2wi2mmlljl9xnhxrmy40zp9dcl72546-cctools-binutils-darwin-wrapper-973.0.1
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/8ndzc47v53lrb6fgs3npib32pn8lgkh1-libcxx-16.0.6-dev
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/8ndzc47v53lrb6fgs3npib32pn8lgkh1-libcxx-16.0.6-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/8ndzc47v53lrb6fgs3npib32pn8lgkh1-libcxx-16.0.6-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/8ndzc47v53lrb6fgs3npib32pn8lgkh1-libcxx-16.0.6-dev
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/6x8f9c0qk65l0wjmyj683ylyh63fjl27-libcxx-16.0.6
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/6x8f9c0qk65l0wjmyj683ylyh63fjl27-libcxx-16.0.6
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/6x8f9c0qk65l0wjmyj683ylyh63fjl27-libcxx-16.0.6
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/6x8f9c0qk65l0wjmyj683ylyh63fjl27-libcxx-16.0.6
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/pcxbfrc8k0s9h1rxmg1n0384hdba8jc3-compiler-rt-libc-16.0.6-dev
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/pcxbfrc8k0s9h1rxmg1n0384hdba8jc3-compiler-rt-libc-16.0.6-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/pcxbfrc8k0s9h1rxmg1n0384hdba8jc3-compiler-rt-libc-16.0.6-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pcxbfrc8k0s9h1rxmg1n0384hdba8jc3-compiler-rt-libc-16.0.6-dev
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/s39ipwn3nmkpqvh5q0glk6rbrf35b48b-compiler-rt-libc-16.0.6
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/s39ipwn3nmkpqvh5q0glk6rbrf35b48b-compiler-rt-libc-16.0.6
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/s39ipwn3nmkpqvh5q0glk6rbrf35b48b-compiler-rt-libc-16.0.6
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/s39ipwn3nmkpqvh5q0glk6rbrf35b48b-compiler-rt-libc-16.0.6
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/lybzq28v1ay0zac24hp0pw38s76ijvsj-libobjc-11.0.0
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/lybzq28v1ay0zac24hp0pw38s76ijvsj-libobjc-11.0.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/lybzq28v1ay0zac24hp0pw38s76ijvsj-libobjc-11.0.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/lybzq28v1ay0zac24hp0pw38s76ijvsj-libobjc-11.0.0
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/py9f8fg7mxxxizirwvjd494947r7ihcx-python3.12-mako-1.3.5
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/py9f8fg7mxxxizirwvjd494947r7ihcx-python3.12-mako-1.3.5
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/py9f8fg7mxxxizirwvjd494947r7ihcx-python3.12-mako-1.3.5
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/py9f8fg7mxxxizirwvjd494947r7ihcx-python3.12-mako-1.3.5
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/q2l7dkbmzsc2i2p9vq2anpp1bfx78kcv-python3.12-markupsafe-2.1.5
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/q2l7dkbmzsc2i2p9vq2anpp1bfx78kcv-python3.12-markupsafe-2.1.5
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/q2l7dkbmzsc2i2p9vq2anpp1bfx78kcv-python3.12-markupsafe-2.1.5
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/q2l7dkbmzsc2i2p9vq2anpp1bfx78kcv-python3.12-markupsafe-2.1.5
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/sjjp9j2nfl66rl19d5mbh0xajfanlall-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gwkch2vkywxcdxy4wjvim78ffcrh7zfy-sdkroot-11.0
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/a2wi2mmlljl9xnhxrmy40zp9dcl72546-cctools-binutils-darwin-wrapper-973.0.1
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/a2wi2mmlljl9xnhxrmy40zp9dcl72546-cctools-binutils-darwin-wrapper-973.0.1
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/a2wi2mmlljl9xnhxrmy40zp9dcl72546-cctools-binutils-darwin-wrapper-973.0.1
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/a2wi2mmlljl9xnhxrmy40zp9dcl72546-cctools-binutils-darwin-wrapper-973.0.1
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/8ndzc47v53lrb6fgs3npib32pn8lgkh1-libcxx-16.0.6-dev
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/8ndzc47v53lrb6fgs3npib32pn8lgkh1-libcxx-16.0.6-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/8ndzc47v53lrb6fgs3npib32pn8lgkh1-libcxx-16.0.6-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/8ndzc47v53lrb6fgs3npib32pn8lgkh1-libcxx-16.0.6-dev
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/6x8f9c0qk65l0wjmyj683ylyh63fjl27-libcxx-16.0.6
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/6x8f9c0qk65l0wjmyj683ylyh63fjl27-libcxx-16.0.6
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/6x8f9c0qk65l0wjmyj683ylyh63fjl27-libcxx-16.0.6
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/6x8f9c0qk65l0wjmyj683ylyh63fjl27-libcxx-16.0.6
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/pcxbfrc8k0s9h1rxmg1n0384hdba8jc3-compiler-rt-libc-16.0.6-dev
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/pcxbfrc8k0s9h1rxmg1n0384hdba8jc3-compiler-rt-libc-16.0.6-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/pcxbfrc8k0s9h1rxmg1n0384hdba8jc3-compiler-rt-libc-16.0.6-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pcxbfrc8k0s9h1rxmg1n0384hdba8jc3-compiler-rt-libc-16.0.6-dev
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/s39ipwn3nmkpqvh5q0glk6rbrf35b48b-compiler-rt-libc-16.0.6
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/s39ipwn3nmkpqvh5q0glk6rbrf35b48b-compiler-rt-libc-16.0.6
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/s39ipwn3nmkpqvh5q0glk6rbrf35b48b-compiler-rt-libc-16.0.6
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/s39ipwn3nmkpqvh5q0glk6rbrf35b48b-compiler-rt-libc-16.0.6
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/04w1mgkhawycg64s4q3n8mkcvma5ppx0-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/lybzq28v1ay0zac24hp0pw38s76ijvsj-libobjc-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/lybzq28v1ay0zac24hp0pw38s76ijvsj-libobjc-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/lybzq28v1ay0zac24hp0pw38s76ijvsj-libobjc-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/lybzq28v1ay0zac24hp0pw38s76ijvsj-libobjc-11.0.0
calling 'postHook' function hook 'makeCmakeFindLibs'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/9gmxic4g1cyg6g6fb3pvrr5yjfk68cba-source
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/9gmxic4g1cyg6g6fb3pvrr5yjfk68cba-source
source root is source
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/ymh218cx3li0nvhi7q7mwpw5zddpnrww-patch-cpu_features-add-support-for-ARM64.diff
patching file cpu_features/CMakeLists.txt
patching file cpu_features/README.md
patching file cpu_features/include/cpu_features_macros.h
patching file cpu_features/src/cpuinfo_aarch64.c
patching file cpu_features/test/CMakeLists.txt
patching file cpu_features/test/cpuinfo_aarch64_test.cc
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
</pre>
```
Running phase: configurePhase
calling 'preConfigure' function hook '_multioutConfig'
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/srp2gdyqvv5c5lsbyp7qps16kylpv8bg-volk-2.5.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/srp2gdyqvv5c5lsbyp7qps16kylpv8bg-volk-2.5.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/srp2gdyqvv5c5lsbyp7qps16kylpv8bg-volk-2.5.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/srp2gdyqvv5c5lsbyp7qps16kylpv8bg-volk-2.5.0/share/doc/volk -DCMAKE_INSTALL_INFODIR=/nix/store/srp2gdyqvv5c5lsbyp7qps16kylpv8bg-volk-2.5.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/srp2gdyqvv5c5lsbyp7qps16kylpv8bg-volk-2.5.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/srp2gdyqvv5c5lsbyp7qps16kylpv8bg-volk-2.5.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/srp2gdyqvv5c5lsbyp7qps16kylpv8bg-volk-2.5.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/srp2gdyqvv5c5lsbyp7qps16kylpv8bg-volk-2.5.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/srp2gdyqvv5c5lsbyp7qps16kylpv8bg-volk-2.5.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/srp2gdyqvv5c5lsbyp7qps16kylpv8bg-volk-2.5.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6/bin/strip -DCMAKE_RANLIB=/nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6/bin/ranlib -DCMAKE_AR=/nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/srp2gdyqvv5c5lsbyp7qps16kylpv8bg-volk-2.5.0 -DCMAKE_CTEST_ARGUMENTS=--exclude-regex;qa_volk_32f_log2_32f 
-- The C compiler identification is Clang 16.0.6
-- The CXX compiler identification is Clang 16.0.6
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/k8mrxviw965lv59hqbln3297jwfffm2w-clang-wrapper-16.0.6/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test HAVE_CX_LIMITED_RANGE
-- Performing Test HAVE_CX_LIMITED_RANGE - Failed
-- Performing Test HAVE_C_LIMITED_RANGE
-- Performing Test HAVE_C_LIMITED_RANGE - Failed
-- Build type set to Release.
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Building Volk with cpu_features
[0mCMake Deprecation Warning at cpu_features/CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.

[0m
-- Looking for dlfcn.h
-- Looking for dlfcn.h - found
-- Looking for getauxval
-- Looking for getauxval - not found
[33mCMake Warning (dev) at cmake/Modules/VolkPython.cmake:52 (find_package):
  Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
  are removed.  Run "cmake --help-policy CMP0148" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  CMakeLists.txt:159 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- Found PythonInterp: /nix/store/3swy1vadi125g0c1vxqp8ykdr749803j-python3-3.12.4/bin/python3 (found suitable version "3.12.4", minimum required is "3")
-- 
-- Python checking for distutils
-- Python checking for distutils - not found
[31mCMake Error at cmake/Modules/VolkPython.cmake:105 (message):
  Python module 'distutils' from Python’s Standard Library not found.  On
  Debian install 'python3-distutils'.
Call Stack (most recent call first):
  CMakeLists.txt:159 (include)

[0m
-- Configuring incomplete, errors occurred!

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@doronbehar

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.6.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328717
