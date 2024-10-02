From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manticoresearch: 6.2.12 -> 6.3.6
Date: Wed, 02 Oct 2024 10:51:59 +0000
Message-ID: <345904.c2388352329@nixpkgs.nixlore.dev>
In-Reply-To: <345904@nixpkgs.nixlore.dev>
References: <345904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345904#issuecomment-2388352329
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get this to build on aarch64-darwin -

cctz fails with `mkdir: cannot create directory 'build': File exists` .
```shellsession
$ nix-store -l /nix/store/2f7zlbbid2qfs5i0kw5x8qiimbdl9cv2-manticore-cctz-0-unstable-2024-05-08.drv
sourcing setup hook '/nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6/nix-support/setup-hook'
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
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wkpac975pr7mad7mnbjf3dhdf4v6ildv-cmake-3.29.6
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
unpacking source archive /nix/store/c16hyqgys9r4qwwy6km1k4fh7aw38yyl-source
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/c16hyqgys9r4qwwy6km1k4fh7aw38yyl-source
source root is source
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
calling 'preConfigure' function hook '_multioutConfig'
fixing cmake files...
mkdir: cannot create directory 'build': File exists
```
which I see is also mentioned here - https://github.com/NixOS/nixpkgs/blob/1ef7ab47629547cfdaeddee7b8cde510bae78d10/pkgs/development/libraries/civetweb/default.nix#L27 - though seems weird if it's only failing on aarch64-darwin.
