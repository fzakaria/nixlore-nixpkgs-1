From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] energyplus: init at 24.1.0
Date: Thu, 01 Aug 2024 10:08:37 +0000
Message-ID: <306971.c2262661089@nixpkgs.nixlore.dev>
In-Reply-To: <306971@nixpkgs.nixlore.dev>
References: <306971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306971#issuecomment-2262661089
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some hints (Thanks!) I added a static glibc version to the builtInputs which resolved the last issue. However after that there appeared the following issue:
```
this derivation will be built:
  /nix/store/xz1cf0r4nljffzn0l3fyn5538dbn30q8-energyplus-24.1.0.drv
building '/nix/store/xz1cf0r4nljffzn0l3fyn5538dbn30q8-energyplus-24.1.0.drv'...
sourcing setup hook '/nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6/nix-support/setup-hook'
sourcing setup hook '/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/nix-support/setup-hook'
sourcing setup hook '/nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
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
sourcing setup hook '/nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh'
sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
sourcing setup hook '/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42/nix-support/setup-hook'
sourcing setup hook '/nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42/nix-support/setup-hook'
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/cg377jl0nkzcd7iskq6gmgr3h7lqm7a6-libglvnd-1.7.0-dev
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/cg377jl0nkzcd7iskq6gmgr3h7lqm7a6-libglvnd-1.7.0-dev
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/b53qhqzw5nxpfi681yjszvg53ak6g85x-glibc-2.39-52-static
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/b53qhqzw5nxpfi681yjszvg53ak6g85x-glibc-2.39-52-static
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/zv6wvr5k8mk40p9hrcsnn024rlzb89cz-libX11-1.8.9-dev
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/zv6wvr5k8mk40p9hrcsnn024rlzb89cz-libX11-1.8.9-dev
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/gv717083r6m9lc02qx04qjyjkywcjgx7-libxcb-1.17.0-dev
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/gv717083r6m9lc02qx04qjyjkywcjgx7-libxcb-1.17.0-dev
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/cp4bas285jiglfch3nxbmzv44cyq53ap-libxcb-1.17.0
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/cp4bas285jiglfch3nxbmzv44cyq53ap-libxcb-1.17.0
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/3kfa58w2gv2w4x8wmck41cjg6ip5bzhp-libXrandr-1.5.4-dev
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/3kfa58w2gv2w4x8wmck41cjg6ip5bzhp-libXrandr-1.5.4-dev
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/kzjjyadcg5gjxpcj3vzlr0abami5974n-libXrender-0.9.11-dev
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/kzjjyadcg5gjxpcj3vzlr0abami5974n-libXrender-0.9.11-dev
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/q4ssclzbg51mv1lrws4nssnhzf1xrkzv-libXrender-0.9.11
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/q4ssclzbg51mv1lrws4nssnhzf1xrkzv-libXrender-0.9.11
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/dkdpymarl3qjjx16bxdc5qnm6mvw2cck-libXrandr-1.5.4
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/dkdpymarl3qjjx16bxdc5qnm6mvw2cck-libXrandr-1.5.4
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/w3acpslsrjf59a6lb5f4gl5lka9rggij-libXinerama-1.1.5-dev
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/w3acpslsrjf59a6lb5f4gl5lka9rggij-libXinerama-1.1.5-dev
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/vn6l30rq5d8023c6ldw1hsvzaxbqdnqs-libXinerama-1.1.5
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/vn6l30rq5d8023c6ldw1hsvzaxbqdnqs-libXinerama-1.1.5
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/dyb2512b883f4nqdv4c3pijdyzy4rxvi-libXcursor-1.2.2-dev
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/dyb2512b883f4nqdv4c3pijdyzy4rxvi-libXcursor-1.2.2-dev
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/0awsl91layljahrj5lpbdrx5xbll4m1f-libXcursor-1.2.2
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/0awsl91layljahrj5lpbdrx5xbll4m1f-libXcursor-1.2.2
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/98xaa6cgnaazailq0klgdxanl733flh0-libXi-1.8.1-dev
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/98xaa6cgnaazailq0klgdxanl733flh0-libXi-1.8.1-dev
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/9iydbadlv1xxrqg457pwq88n153ylcwf-libXfixes-6.0.1-dev
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/9iydbadlv1xxrqg457pwq88n153ylcwf-libXfixes-6.0.1-dev
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/99k9431pk5m5zr0n1hvqby398785j43s-libXfixes-6.0.1
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/99k9431pk5m5zr0n1hvqby398785j43s-libXfixes-6.0.1
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/2s0rdrmmk41br5i996r26ggy7wxmchdq-libXext-1.3.6-dev
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/2s0rdrmmk41br5i996r26ggy7wxmchdq-libXext-1.3.6-dev
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/vs9dq9zagsql89mpws5b5rxki3aq5mpf-libXau-1.0.11-dev
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/vs9dq9zagsql89mpws5b5rxki3aq5mpf-libXau-1.0.11-dev
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/r3q5i3lhgn75f3pjh7p43fl6dimhh7wj-libXau-1.0.11
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/r3q5i3lhgn75f3pjh7p43fl6dimhh7wj-libXau-1.0.11
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6
calling 'envBuildBuildHook' function hook 'addPythonPath' /nix/store/zj91xq030vl12ixm62kpwfsib56ifcnj-libXi-1.8.1
calling 'envBuildBuildHook' function hook 'sysconfigdataHook' /nix/store/zj91xq030vl12ixm62kpwfsib56ifcnj-libXi-1.8.1
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/cg377jl0nkzcd7iskq6gmgr3h7lqm7a6-libglvnd-1.7.0-dev
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/cg377jl0nkzcd7iskq6gmgr3h7lqm7a6-libglvnd-1.7.0-dev
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/b53qhqzw5nxpfi681yjszvg53ak6g85x-glibc-2.39-52-static
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/b53qhqzw5nxpfi681yjszvg53ak6g85x-glibc-2.39-52-static
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/zv6wvr5k8mk40p9hrcsnn024rlzb89cz-libX11-1.8.9-dev
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/zv6wvr5k8mk40p9hrcsnn024rlzb89cz-libX11-1.8.9-dev
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/gv717083r6m9lc02qx04qjyjkywcjgx7-libxcb-1.17.0-dev
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/gv717083r6m9lc02qx04qjyjkywcjgx7-libxcb-1.17.0-dev
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/cp4bas285jiglfch3nxbmzv44cyq53ap-libxcb-1.17.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/cp4bas285jiglfch3nxbmzv44cyq53ap-libxcb-1.17.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/3kfa58w2gv2w4x8wmck41cjg6ip5bzhp-libXrandr-1.5.4-dev
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/3kfa58w2gv2w4x8wmck41cjg6ip5bzhp-libXrandr-1.5.4-dev
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/kzjjyadcg5gjxpcj3vzlr0abami5974n-libXrender-0.9.11-dev
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/kzjjyadcg5gjxpcj3vzlr0abami5974n-libXrender-0.9.11-dev
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/q4ssclzbg51mv1lrws4nssnhzf1xrkzv-libXrender-0.9.11
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/q4ssclzbg51mv1lrws4nssnhzf1xrkzv-libXrender-0.9.11
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/dkdpymarl3qjjx16bxdc5qnm6mvw2cck-libXrandr-1.5.4
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/dkdpymarl3qjjx16bxdc5qnm6mvw2cck-libXrandr-1.5.4
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/w3acpslsrjf59a6lb5f4gl5lka9rggij-libXinerama-1.1.5-dev
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/w3acpslsrjf59a6lb5f4gl5lka9rggij-libXinerama-1.1.5-dev
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/vn6l30rq5d8023c6ldw1hsvzaxbqdnqs-libXinerama-1.1.5
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/vn6l30rq5d8023c6ldw1hsvzaxbqdnqs-libXinerama-1.1.5
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/dyb2512b883f4nqdv4c3pijdyzy4rxvi-libXcursor-1.2.2-dev
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/dyb2512b883f4nqdv4c3pijdyzy4rxvi-libXcursor-1.2.2-dev
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/0awsl91layljahrj5lpbdrx5xbll4m1f-libXcursor-1.2.2
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/0awsl91layljahrj5lpbdrx5xbll4m1f-libXcursor-1.2.2
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/98xaa6cgnaazailq0klgdxanl733flh0-libXi-1.8.1-dev
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/98xaa6cgnaazailq0klgdxanl733flh0-libXi-1.8.1-dev
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/9iydbadlv1xxrqg457pwq88n153ylcwf-libXfixes-6.0.1-dev
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/9iydbadlv1xxrqg457pwq88n153ylcwf-libXfixes-6.0.1-dev
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/99k9431pk5m5zr0n1hvqby398785j43s-libXfixes-6.0.1
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/99k9431pk5m5zr0n1hvqby398785j43s-libXfixes-6.0.1
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/2s0rdrmmk41br5i996r26ggy7wxmchdq-libXext-1.3.6-dev
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/2s0rdrmmk41br5i996r26ggy7wxmchdq-libXext-1.3.6-dev
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/vs9dq9zagsql89mpws5b5rxki3aq5mpf-libXau-1.0.11-dev
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/vs9dq9zagsql89mpws5b5rxki3aq5mpf-libXau-1.0.11-dev
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/r3q5i3lhgn75f3pjh7p43fl6dimhh7wj-libXau-1.0.11
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/r3q5i3lhgn75f3pjh7p43fl6dimhh7wj-libXau-1.0.11
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/zj91xq030vl12ixm62kpwfsib56ifcnj-libXi-1.8.1
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/zj91xq030vl12ixm62kpwfsib56ifcnj-libXi-1.8.1
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/cg377jl0nkzcd7iskq6gmgr3h7lqm7a6-libglvnd-1.7.0-dev
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/cg377jl0nkzcd7iskq6gmgr3h7lqm7a6-libglvnd-1.7.0-dev
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/b53qhqzw5nxpfi681yjszvg53ak6g85x-glibc-2.39-52-static
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/b53qhqzw5nxpfi681yjszvg53ak6g85x-glibc-2.39-52-static
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/zv6wvr5k8mk40p9hrcsnn024rlzb89cz-libX11-1.8.9-dev
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/zv6wvr5k8mk40p9hrcsnn024rlzb89cz-libX11-1.8.9-dev
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/gv717083r6m9lc02qx04qjyjkywcjgx7-libxcb-1.17.0-dev
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/gv717083r6m9lc02qx04qjyjkywcjgx7-libxcb-1.17.0-dev
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/cp4bas285jiglfch3nxbmzv44cyq53ap-libxcb-1.17.0
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/cp4bas285jiglfch3nxbmzv44cyq53ap-libxcb-1.17.0
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/3kfa58w2gv2w4x8wmck41cjg6ip5bzhp-libXrandr-1.5.4-dev
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/3kfa58w2gv2w4x8wmck41cjg6ip5bzhp-libXrandr-1.5.4-dev
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/kzjjyadcg5gjxpcj3vzlr0abami5974n-libXrender-0.9.11-dev
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/kzjjyadcg5gjxpcj3vzlr0abami5974n-libXrender-0.9.11-dev
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/q4ssclzbg51mv1lrws4nssnhzf1xrkzv-libXrender-0.9.11
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/q4ssclzbg51mv1lrws4nssnhzf1xrkzv-libXrender-0.9.11
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/dkdpymarl3qjjx16bxdc5qnm6mvw2cck-libXrandr-1.5.4
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/dkdpymarl3qjjx16bxdc5qnm6mvw2cck-libXrandr-1.5.4
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/w3acpslsrjf59a6lb5f4gl5lka9rggij-libXinerama-1.1.5-dev
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/w3acpslsrjf59a6lb5f4gl5lka9rggij-libXinerama-1.1.5-dev
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/vn6l30rq5d8023c6ldw1hsvzaxbqdnqs-libXinerama-1.1.5
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/vn6l30rq5d8023c6ldw1hsvzaxbqdnqs-libXinerama-1.1.5
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/dyb2512b883f4nqdv4c3pijdyzy4rxvi-libXcursor-1.2.2-dev
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/dyb2512b883f4nqdv4c3pijdyzy4rxvi-libXcursor-1.2.2-dev
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/0awsl91layljahrj5lpbdrx5xbll4m1f-libXcursor-1.2.2
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/0awsl91layljahrj5lpbdrx5xbll4m1f-libXcursor-1.2.2
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/98xaa6cgnaazailq0klgdxanl733flh0-libXi-1.8.1-dev
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/98xaa6cgnaazailq0klgdxanl733flh0-libXi-1.8.1-dev
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/9iydbadlv1xxrqg457pwq88n153ylcwf-libXfixes-6.0.1-dev
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/9iydbadlv1xxrqg457pwq88n153ylcwf-libXfixes-6.0.1-dev
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/99k9431pk5m5zr0n1hvqby398785j43s-libXfixes-6.0.1
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/99k9431pk5m5zr0n1hvqby398785j43s-libXfixes-6.0.1
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/2s0rdrmmk41br5i996r26ggy7wxmchdq-libXext-1.3.6-dev
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/2s0rdrmmk41br5i996r26ggy7wxmchdq-libXext-1.3.6-dev
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/vs9dq9zagsql89mpws5b5rxki3aq5mpf-libXau-1.0.11-dev
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/vs9dq9zagsql89mpws5b5rxki3aq5mpf-libXau-1.0.11-dev
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/r3q5i3lhgn75f3pjh7p43fl6dimhh7wj-libXau-1.0.11
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/r3q5i3lhgn75f3pjh7p43fl6dimhh7wj-libXau-1.0.11
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6
calling 'envBuildTargetHook' function hook 'addPythonPath' /nix/store/zj91xq030vl12ixm62kpwfsib56ifcnj-libXi-1.8.1
calling 'envBuildTargetHook' function hook 'sysconfigdataHook' /nix/store/zj91xq030vl12ixm62kpwfsib56ifcnj-libXi-1.8.1
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/cg377jl0nkzcd7iskq6gmgr3h7lqm7a6-libglvnd-1.7.0-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/cg377jl0nkzcd7iskq6gmgr3h7lqm7a6-libglvnd-1.7.0-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cg377jl0nkzcd7iskq6gmgr3h7lqm7a6-libglvnd-1.7.0-dev
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/b53qhqzw5nxpfi681yjszvg53ak6g85x-glibc-2.39-52-static
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/b53qhqzw5nxpfi681yjszvg53ak6g85x-glibc-2.39-52-static
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/b53qhqzw5nxpfi681yjszvg53ak6g85x-glibc-2.39-52-static
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/zv6wvr5k8mk40p9hrcsnn024rlzb89cz-libX11-1.8.9-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/zv6wvr5k8mk40p9hrcsnn024rlzb89cz-libX11-1.8.9-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zv6wvr5k8mk40p9hrcsnn024rlzb89cz-libX11-1.8.9-dev
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/gv717083r6m9lc02qx04qjyjkywcjgx7-libxcb-1.17.0-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/gv717083r6m9lc02qx04qjyjkywcjgx7-libxcb-1.17.0-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gv717083r6m9lc02qx04qjyjkywcjgx7-libxcb-1.17.0-dev
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/cp4bas285jiglfch3nxbmzv44cyq53ap-libxcb-1.17.0
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/cp4bas285jiglfch3nxbmzv44cyq53ap-libxcb-1.17.0
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cp4bas285jiglfch3nxbmzv44cyq53ap-libxcb-1.17.0
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/3kfa58w2gv2w4x8wmck41cjg6ip5bzhp-libXrandr-1.5.4-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/3kfa58w2gv2w4x8wmck41cjg6ip5bzhp-libXrandr-1.5.4-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/3kfa58w2gv2w4x8wmck41cjg6ip5bzhp-libXrandr-1.5.4-dev
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/kzjjyadcg5gjxpcj3vzlr0abami5974n-libXrender-0.9.11-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/kzjjyadcg5gjxpcj3vzlr0abami5974n-libXrender-0.9.11-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kzjjyadcg5gjxpcj3vzlr0abami5974n-libXrender-0.9.11-dev
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/q4ssclzbg51mv1lrws4nssnhzf1xrkzv-libXrender-0.9.11
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/q4ssclzbg51mv1lrws4nssnhzf1xrkzv-libXrender-0.9.11
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/q4ssclzbg51mv1lrws4nssnhzf1xrkzv-libXrender-0.9.11
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/dkdpymarl3qjjx16bxdc5qnm6mvw2cck-libXrandr-1.5.4
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/dkdpymarl3qjjx16bxdc5qnm6mvw2cck-libXrandr-1.5.4
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dkdpymarl3qjjx16bxdc5qnm6mvw2cck-libXrandr-1.5.4
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/w3acpslsrjf59a6lb5f4gl5lka9rggij-libXinerama-1.1.5-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/w3acpslsrjf59a6lb5f4gl5lka9rggij-libXinerama-1.1.5-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/w3acpslsrjf59a6lb5f4gl5lka9rggij-libXinerama-1.1.5-dev
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/vn6l30rq5d8023c6ldw1hsvzaxbqdnqs-libXinerama-1.1.5
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/vn6l30rq5d8023c6ldw1hsvzaxbqdnqs-libXinerama-1.1.5
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/vn6l30rq5d8023c6ldw1hsvzaxbqdnqs-libXinerama-1.1.5
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/dyb2512b883f4nqdv4c3pijdyzy4rxvi-libXcursor-1.2.2-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/dyb2512b883f4nqdv4c3pijdyzy4rxvi-libXcursor-1.2.2-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dyb2512b883f4nqdv4c3pijdyzy4rxvi-libXcursor-1.2.2-dev
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/0awsl91layljahrj5lpbdrx5xbll4m1f-libXcursor-1.2.2
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/0awsl91layljahrj5lpbdrx5xbll4m1f-libXcursor-1.2.2
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/0awsl91layljahrj5lpbdrx5xbll4m1f-libXcursor-1.2.2
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/98xaa6cgnaazailq0klgdxanl733flh0-libXi-1.8.1-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/98xaa6cgnaazailq0klgdxanl733flh0-libXi-1.8.1-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/98xaa6cgnaazailq0klgdxanl733flh0-libXi-1.8.1-dev
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/9iydbadlv1xxrqg457pwq88n153ylcwf-libXfixes-6.0.1-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/9iydbadlv1xxrqg457pwq88n153ylcwf-libXfixes-6.0.1-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/9iydbadlv1xxrqg457pwq88n153ylcwf-libXfixes-6.0.1-dev
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/99k9431pk5m5zr0n1hvqby398785j43s-libXfixes-6.0.1
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/99k9431pk5m5zr0n1hvqby398785j43s-libXfixes-6.0.1
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/99k9431pk5m5zr0n1hvqby398785j43s-libXfixes-6.0.1
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/2s0rdrmmk41br5i996r26ggy7wxmchdq-libXext-1.3.6-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/2s0rdrmmk41br5i996r26ggy7wxmchdq-libXext-1.3.6-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/2s0rdrmmk41br5i996r26ggy7wxmchdq-libXext-1.3.6-dev
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/vs9dq9zagsql89mpws5b5rxki3aq5mpf-libXau-1.0.11-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/vs9dq9zagsql89mpws5b5rxki3aq5mpf-libXau-1.0.11-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/vs9dq9zagsql89mpws5b5rxki3aq5mpf-libXau-1.0.11-dev
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/r3q5i3lhgn75f3pjh7p43fl6dimhh7wj-libXau-1.0.11
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/r3q5i3lhgn75f3pjh7p43fl6dimhh7wj-libXau-1.0.11
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/r3q5i3lhgn75f3pjh7p43fl6dimhh7wj-libXau-1.0.11
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6
calling 'envHostHostHook' function hook 'addCMakeParams' /nix/store/zj91xq030vl12ixm62kpwfsib56ifcnj-libXi-1.8.1
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/zj91xq030vl12ixm62kpwfsib56ifcnj-libXi-1.8.1
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zj91xq030vl12ixm62kpwfsib56ifcnj-libXi-1.8.1
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/cg377jl0nkzcd7iskq6gmgr3h7lqm7a6-libglvnd-1.7.0-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/cg377jl0nkzcd7iskq6gmgr3h7lqm7a6-libglvnd-1.7.0-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cg377jl0nkzcd7iskq6gmgr3h7lqm7a6-libglvnd-1.7.0-dev
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/b53qhqzw5nxpfi681yjszvg53ak6g85x-glibc-2.39-52-static
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/b53qhqzw5nxpfi681yjszvg53ak6g85x-glibc-2.39-52-static
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/b53qhqzw5nxpfi681yjszvg53ak6g85x-glibc-2.39-52-static
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/zv6wvr5k8mk40p9hrcsnn024rlzb89cz-libX11-1.8.9-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/zv6wvr5k8mk40p9hrcsnn024rlzb89cz-libX11-1.8.9-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zv6wvr5k8mk40p9hrcsnn024rlzb89cz-libX11-1.8.9-dev
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/gv717083r6m9lc02qx04qjyjkywcjgx7-libxcb-1.17.0-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/gv717083r6m9lc02qx04qjyjkywcjgx7-libxcb-1.17.0-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gv717083r6m9lc02qx04qjyjkywcjgx7-libxcb-1.17.0-dev
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/cp4bas285jiglfch3nxbmzv44cyq53ap-libxcb-1.17.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/cp4bas285jiglfch3nxbmzv44cyq53ap-libxcb-1.17.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cp4bas285jiglfch3nxbmzv44cyq53ap-libxcb-1.17.0
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/3kfa58w2gv2w4x8wmck41cjg6ip5bzhp-libXrandr-1.5.4-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/3kfa58w2gv2w4x8wmck41cjg6ip5bzhp-libXrandr-1.5.4-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/3kfa58w2gv2w4x8wmck41cjg6ip5bzhp-libXrandr-1.5.4-dev
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/kzjjyadcg5gjxpcj3vzlr0abami5974n-libXrender-0.9.11-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/kzjjyadcg5gjxpcj3vzlr0abami5974n-libXrender-0.9.11-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kzjjyadcg5gjxpcj3vzlr0abami5974n-libXrender-0.9.11-dev
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/q4ssclzbg51mv1lrws4nssnhzf1xrkzv-libXrender-0.9.11
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/q4ssclzbg51mv1lrws4nssnhzf1xrkzv-libXrender-0.9.11
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/q4ssclzbg51mv1lrws4nssnhzf1xrkzv-libXrender-0.9.11
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/dkdpymarl3qjjx16bxdc5qnm6mvw2cck-libXrandr-1.5.4
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/dkdpymarl3qjjx16bxdc5qnm6mvw2cck-libXrandr-1.5.4
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dkdpymarl3qjjx16bxdc5qnm6mvw2cck-libXrandr-1.5.4
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/w3acpslsrjf59a6lb5f4gl5lka9rggij-libXinerama-1.1.5-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/w3acpslsrjf59a6lb5f4gl5lka9rggij-libXinerama-1.1.5-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/w3acpslsrjf59a6lb5f4gl5lka9rggij-libXinerama-1.1.5-dev
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/vn6l30rq5d8023c6ldw1hsvzaxbqdnqs-libXinerama-1.1.5
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/vn6l30rq5d8023c6ldw1hsvzaxbqdnqs-libXinerama-1.1.5
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/vn6l30rq5d8023c6ldw1hsvzaxbqdnqs-libXinerama-1.1.5
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/dyb2512b883f4nqdv4c3pijdyzy4rxvi-libXcursor-1.2.2-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/dyb2512b883f4nqdv4c3pijdyzy4rxvi-libXcursor-1.2.2-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dyb2512b883f4nqdv4c3pijdyzy4rxvi-libXcursor-1.2.2-dev
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/0awsl91layljahrj5lpbdrx5xbll4m1f-libXcursor-1.2.2
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/0awsl91layljahrj5lpbdrx5xbll4m1f-libXcursor-1.2.2
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/0awsl91layljahrj5lpbdrx5xbll4m1f-libXcursor-1.2.2
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/98xaa6cgnaazailq0klgdxanl733flh0-libXi-1.8.1-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/98xaa6cgnaazailq0klgdxanl733flh0-libXi-1.8.1-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/98xaa6cgnaazailq0klgdxanl733flh0-libXi-1.8.1-dev
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/9iydbadlv1xxrqg457pwq88n153ylcwf-libXfixes-6.0.1-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/9iydbadlv1xxrqg457pwq88n153ylcwf-libXfixes-6.0.1-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/9iydbadlv1xxrqg457pwq88n153ylcwf-libXfixes-6.0.1-dev
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/99k9431pk5m5zr0n1hvqby398785j43s-libXfixes-6.0.1
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/99k9431pk5m5zr0n1hvqby398785j43s-libXfixes-6.0.1
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/99k9431pk5m5zr0n1hvqby398785j43s-libXfixes-6.0.1
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/2s0rdrmmk41br5i996r26ggy7wxmchdq-libXext-1.3.6-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/2s0rdrmmk41br5i996r26ggy7wxmchdq-libXext-1.3.6-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/2s0rdrmmk41br5i996r26ggy7wxmchdq-libXext-1.3.6-dev
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/vs9dq9zagsql89mpws5b5rxki3aq5mpf-libXau-1.0.11-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/vs9dq9zagsql89mpws5b5rxki3aq5mpf-libXau-1.0.11-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/vs9dq9zagsql89mpws5b5rxki3aq5mpf-libXau-1.0.11-dev
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/r3q5i3lhgn75f3pjh7p43fl6dimhh7wj-libXau-1.0.11
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/r3q5i3lhgn75f3pjh7p43fl6dimhh7wj-libXau-1.0.11
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/r3q5i3lhgn75f3pjh7p43fl6dimhh7wj-libXau-1.0.11
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6
calling 'envHostTargetHook' function hook 'addCMakeParams' /nix/store/zj91xq030vl12ixm62kpwfsib56ifcnj-libXi-1.8.1
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/zj91xq030vl12ixm62kpwfsib56ifcnj-libXi-1.8.1
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zj91xq030vl12ixm62kpwfsib56ifcnj-libXi-1.8.1
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/aqckch626lg0vxh41dabyzrq0jx7gdk5-cmake-3.29.6
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pg90p34kys2famxnq7925sbgj4jrnsi8-binutils-wrapper-2.42
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cg377jl0nkzcd7iskq6gmgr3h7lqm7a6-libglvnd-1.7.0-dev
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/b53qhqzw5nxpfi681yjszvg53ak6g85x-glibc-2.39-52-static
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/26gsg95lcdmdzc6pdxp8njps92giskxw-binutils-wrapper-2.42
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zv6wvr5k8mk40p9hrcsnn024rlzb89cz-libX11-1.8.9-dev
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gv717083r6m9lc02qx04qjyjkywcjgx7-libxcb-1.17.0-dev
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cp4bas285jiglfch3nxbmzv44cyq53ap-libxcb-1.17.0
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/3kfa58w2gv2w4x8wmck41cjg6ip5bzhp-libXrandr-1.5.4-dev
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kzjjyadcg5gjxpcj3vzlr0abami5974n-libXrender-0.9.11-dev
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/q4ssclzbg51mv1lrws4nssnhzf1xrkzv-libXrender-0.9.11
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dkdpymarl3qjjx16bxdc5qnm6mvw2cck-libXrandr-1.5.4
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/w3acpslsrjf59a6lb5f4gl5lka9rggij-libXinerama-1.1.5-dev
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/vn6l30rq5d8023c6ldw1hsvzaxbqdnqs-libXinerama-1.1.5
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dyb2512b883f4nqdv4c3pijdyzy4rxvi-libXcursor-1.2.2-dev
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/0awsl91layljahrj5lpbdrx5xbll4m1f-libXcursor-1.2.2
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/98xaa6cgnaazailq0klgdxanl733flh0-libXi-1.8.1-dev
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/9iydbadlv1xxrqg457pwq88n153ylcwf-libXfixes-6.0.1-dev
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/99k9431pk5m5zr0n1hvqby398785j43s-libXfixes-6.0.1
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/2s0rdrmmk41br5i996r26ggy7wxmchdq-libXext-1.3.6-dev
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/vs9dq9zagsql89mpws5b5rxki3aq5mpf-libXau-1.0.11-dev
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/r3q5i3lhgn75f3pjh7p43fl6dimhh7wj-libXau-1.0.11
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6
calling 'envTargetTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zj91xq030vl12ixm62kpwfsib56ifcnj-libXi-1.8.1
calling 'postHook' function hook 'makeCmakeFindLibs'
Running phase: unpackPhase
unpacking source archive /nix/store/2y3frfc9nvynkqx1z7sfrvq0v7i43fqx-EnergyPlus
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/2y3frfc9nvynkqx1z7sfrvq0v7i43fqx-EnergyPlus
source root is EnergyPlus
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./third_party/Expat/conftools/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./third_party/Expat/conftools/config.guess
Running phase: configurePhase
calling 'preConfigure' function hook '_multioutConfig'
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/hjrs5j3l2l7vmbhwk38wcx86ig31ar59-energyplus-24.1.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/hjrs5j3l2l7vmbhwk38wcx86ig31ar59-energyplus-24.1.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/hjrs5j3l2l7vmbhwk38wcx86ig31ar59-energyplus-24.1.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/hjrs5j3l2l7vmbhwk38wcx86ig31ar59-energyplus-24.1.0/share/doc/EnergyPlus -DCMAKE_INSTALL_INFODIR=/nix/store/hjrs5j3l2l7vmbhwk38wcx86ig31ar59-energyplus-24.1.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/hjrs5j3l2l7vmbhwk38wcx86ig31ar59-energyplus-24.1.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/hjrs5j3l2l7vmbhwk38wcx86ig31ar59-energyplus-24.1.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/hjrs5j3l2l7vmbhwk38wcx86ig31ar59-energyplus-24.1.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/hjrs5j3l2l7vmbhwk38wcx86ig31ar59-energyplus-24.1.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/hjrs5j3l2l7vmbhwk38wcx86ig31ar59-energyplus-24.1.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/hjrs5j3l2l7vmbhwk38wcx86ig31ar59-energyplus-24.1.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/ranlib -DCMAKE_AR=/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/hjrs5j3l2l7vmbhwk38wcx86ig31ar59-energyplus-24.1.0 -DBUILD_FORTRAN=ON -DBUILD_PACKAGE=ON -DENABLE_UNITY=ON -DSINGLE_PROJECT=OFF -DLINK_WITH_PYTHON=ON 
-- The C compiler identification is GNU 13.3.0
-- The CXX compiler identification is GNU 13.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Found OpenGL: /nix/store/rcvwvfgk5dkwc3a8sza5q0351h8axbkh-libglvnd-1.7.0/lib/libOpenGL.so
-- Found Python: /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/bin/python3.12 (found suitable version "3.12.4", minimum required is "3.12") found components: Interpreter Development Development.Module Development.Embed
-- JsonCpp Version: 1.9.3
-- Looking for C++ include clocale
-- Looking for C++ include clocale - found
-- Looking for localeconv
-- Looking for localeconv - found
-- Looking for C++ include sys/types.h
-- Looking for C++ include sys/types.h - found
-- Looking for C++ include stdint.h
-- Looking for C++ include stdint.h - found
-- Looking for C++ include stddef.h
-- Looking for C++ include stddef.h - found
-- Check size of lconv
-- Check size of lconv - done
-- Performing Test HAVE_DECIMAL_POINT
-- Performing Test HAVE_DECIMAL_POINT - Success
-- Looking for dlfcn.h
-- Looking for dlfcn.h - found
-- Looking for fcntl.h
-- Looking for fcntl.h - found
-- Looking for inttypes.h
-- Looking for inttypes.h - found
-- Looking for memory.h
-- Looking for memory.h - found
-- Looking for stdlib.h
-- Looking for stdlib.h - found
-- Looking for strings.h
-- Looking for strings.h - found
-- Looking for string.h
-- Looking for string.h - found
-- Looking for sys/stat.h
-- Looking for sys/stat.h - found
-- Looking for unistd.h
-- Looking for unistd.h - found
-- Looking for getpagesize
-- Looking for getpagesize - found
-- Looking for bcopy
-- Looking for bcopy - found
-- Looking for memmove
-- Looking for memmove - found
-- Looking for mmap
-- Looking for mmap - found
-- Looking for off_t
-- Looking for off_t - not found
-- Looking for size_t
-- Looking for size_t - not found
-- Check size of off64_t
-- Check size of off64_t - done
-- Looking for fseeko
-- Looking for fseeko - found
-- Looking for unistd.h
-- Looking for unistd.h - found
-- Module support is disabled.
-- Version: 8.0.1
-- Build type: Release
-- CXX_STANDARD: 17
-- Performing Test has_std_17_flag
-- Performing Test has_std_17_flag - Success
-- Performing Test has_std_1z_flag
-- Performing Test has_std_1z_flag - Success
-- Performing Test SUPPORTS_USER_DEFINED_LITERALS
-- Performing Test SUPPORTS_USER_DEFINED_LITERALS - Success
-- Performing Test FMT_HAS_VARIANT
-- Performing Test FMT_HAS_VARIANT - Success
-- Required features: cxx_variadic_templates
-- Looking for strtod_l
-- Looking for strtod_l - not found
-- Found OpenMP_C: -fopenmp (found version "4.5")
-- Found OpenMP_CXX: -fopenmp (found version "4.5")
-- Found OpenMP: TRUE (found version "4.5")
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
-- Using X11 for window creation
-- Found X11: /nix/store/qkgg5i13r0mjikb8xjgpm149j1hgvnxa-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9/lib/libX11.so;/nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/94sinl3kmf4byyjgfpy4mmm9crwj8imc-libX11-1.8.9/lib/libX11.so;/nix/store/053wlpj13qsrvq01fmky8gjj4amz2wbj-libXext-1.3.6/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
Python_LIBRARIES=/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/libpython3.12.so
RESOLVED_PYTHON_LIBRARY=/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/libpython3.12.so.1.0
-- Found OpenMP: TRUE (found version "4.5") found components: CXX
-- Looking for a Fortran compiler
-- Looking for a Fortran compiler - /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0/bin/gfortran
-- The Fortran compiler identification is GNU 13.3.0
-- Detecting Fortran compiler ABI info
-- Detecting Fortran compiler ABI info - done
-- Check for working Fortran compiler: /nix/store/l6m6xfk2wkrhzcw86c1rqzpnk752km7y-gfortran-wrapper-13.3.0/bin/gfortran - skipped
Installer name is set to 'EnergyPlus-24.2.0-Unknown-Linux--x86_64'
CMake Warning (dev) at cmake/Install.cmake:664 (message):
  BUILD_DOCS isn't enabled, so package won't include the PDFs
Call Stack (most recent call first):
  CMakeLists.txt:416 (include)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Configuring done (6.2s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/EnergyPlus/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j32 SHELL=/nix/store/i1x9sidnvhhbbha2zhgpxkhpysw6ajmr-bash-5.2p26/bin/bash package -j1
[  0%] Building CXX object third_party/ssc/splinter/CMakeFiles/splinter.dir/bspline.cpp.o
[  0%] Building CXX object third_party/ssc/splinter/CMakeFiles/splinter.dir/bsplinebasis.cpp.o
[  0%] Building CXX object third_party/ssc/splinter/CMakeFiles/splinter.dir/bsplinebasis1d.cpp.o
[  0%] Building CXX object third_party/ssc/splinter/CMakeFiles/splinter.dir/bsplinebuilder.cpp.o
[  0%] Building CXX object third_party/ssc/splinter/CMakeFiles/splinter.dir/datapoint.cpp.o
[  1%] Building CXX object third_party/ssc/splinter/CMakeFiles/splinter.dir/datatable.cpp.o
[  1%] Building CXX object third_party/ssc/splinter/CMakeFiles/splinter.dir/function.cpp.o
[  1%] Building CXX object third_party/ssc/splinter/CMakeFiles/splinter.dir/knots.cpp.o
[  1%] Building CXX object third_party/ssc/splinter/CMakeFiles/splinter.dir/mykroneckerproduct.cpp.o
[  1%] Building CXX object third_party/ssc/splinter/CMakeFiles/splinter.dir/serializer.cpp.o
[  1%] Building CXX object third_party/ssc/splinter/CMakeFiles/splinter.dir/utilities.cpp.o
[  2%] Linking CXX static library ../../../Products/splinter.a
/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/ar qc ../../../Products/splinter.a CMakeFiles/splinter.dir/bspline.cpp.o CMakeFiles/splinter.dir/bsplinebasis.cpp.o CMakeFiles/splinter.dir/bsplinebasis1d.cpp.o CMakeFiles/splinter.dir/bsplinebuilder.cpp.o CMakeFiles/splinter.dir/datapoint.cpp.o CMakeFiles/splinter.dir/datatable.cpp.o CMakeFiles/splinter.dir/function.cpp.o CMakeFiles/splinter.dir/knots.cpp.o CMakeFiles/splinter.dir/mykroneckerproduct.cpp.o CMakeFiles/splinter.dir/serializer.cpp.o CMakeFiles/splinter.dir/utilities.cpp.o
/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/ranlib ../../../Products/splinter.a
[  2%] Built target splinter
[  3%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_battery.cpp.o
[  3%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_battery_capacity.cpp.o
[  3%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_battery_dispatch.cpp.o
[  3%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_battery_lifetime.cpp.o
[  3%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_battery_lifetime_calendar_cycle.cpp.o
[  3%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_battery_lifetime_nmc.cpp.o
[  4%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_battery_powerflow.cpp.o
[  4%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_battery_voltage.cpp.o
[  4%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_irradproc.cpp.o
[  4%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_miniz.cpp.o
[  4%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_ondinv.cpp.o
[  4%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_pv_incidence_modifier.cpp.o
[  5%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_pv_shade_loss_mpp.cpp.o
[  5%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_pvinv.cpp.o
[  5%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_pvshade.cpp.o
[  5%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_pvwatts.cpp.o
[  5%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_resilience.cpp.o
[  5%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_sandia.cpp.o
[  6%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_shared_inverter.cpp.o
[  6%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_time.cpp.o
[  6%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_util.cpp.o
[  6%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_utility_rate.cpp.o
[  6%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_utility_rate_equations.cpp.o
[  6%] Building CXX object third_party/ssc/shared/CMakeFiles/shared.dir/lib_weatherfile.cpp.o
[  7%] Linking CXX static library ../../../Products/shared.a
/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/ar qc ../../../Products/shared.a CMakeFiles/shared.dir/lib_battery.cpp.o CMakeFiles/shared.dir/lib_battery_capacity.cpp.o CMakeFiles/shared.dir/lib_battery_dispatch.cpp.o CMakeFiles/shared.dir/lib_battery_lifetime.cpp.o CMakeFiles/shared.dir/lib_battery_lifetime_calendar_cycle.cpp.o CMakeFiles/shared.dir/lib_battery_lifetime_nmc.cpp.o CMakeFiles/shared.dir/lib_battery_powerflow.cpp.o CMakeFiles/shared.dir/lib_battery_voltage.cpp.o CMakeFiles/shared.dir/lib_irradproc.cpp.o CMakeFiles/shared.dir/lib_miniz.cpp.o CMakeFiles/shared.dir/lib_ondinv.cpp.o CMakeFiles/shared.dir/lib_pv_incidence_modifier.cpp.o CMakeFiles/shared.dir/lib_pv_shade_loss_mpp.cpp.o CMakeFiles/shared.dir/lib_pvinv.cpp.o CMakeFiles/shared.dir/lib_pvshade.cpp.o CMakeFiles/shared.dir/lib_pvwatts.cpp.o CMakeFiles/shared.dir/lib_resilience.cpp.o CMakeFiles/shared.dir/lib_sandia.cpp.o CMakeFiles/shared.dir/lib_shared_inverter.cpp.o CMakeFiles/shared.dir/lib_time.cpp.o CMakeFiles/shared.dir/lib_util.cpp.o CMakeFiles/shared.dir/lib_utility_rate.cpp.o CMakeFiles/shared.dir/lib_utility_rate_equations.cpp.o CMakeFiles/shared.dir/lib_weatherfile.cpp.o
/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/ranlib ../../../Products/shared.a
[  7%] Built target shared
[  7%] Building CXX object third_party/ssc/jsoncpp/src/lib_json/CMakeFiles/jsoncpp_lib.dir/json_reader.cpp.o
[  8%] Building CXX object third_party/ssc/jsoncpp/src/lib_json/CMakeFiles/jsoncpp_lib.dir/json_value.cpp.o
[  8%] Building CXX object third_party/ssc/jsoncpp/src/lib_json/CMakeFiles/jsoncpp_lib.dir/json_writer.cpp.o
[  8%] Linking CXX static library ../../../../../Products/libjsoncpp.a
/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/ar qc ../../../../../Products/libjsoncpp.a CMakeFiles/jsoncpp_lib.dir/json_reader.cpp.o CMakeFiles/jsoncpp_lib.dir/json_value.cpp.o CMakeFiles/jsoncpp_lib.dir/json_writer.cpp.o
/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/ranlib ../../../../../Products/libjsoncpp.a
[  8%] Built target jsoncpp_lib
[  8%] Building CXX object third_party/ssc/ssc/CMakeFiles/ssc.dir/cmod_pvwattsv5.cpp.o
[  8%] Building CXX object third_party/ssc/ssc/CMakeFiles/ssc.dir/common.cpp.o
[  8%] Building CXX object third_party/ssc/ssc/CMakeFiles/ssc.dir/common_financial.cpp.o
[  9%] Building CXX object third_party/ssc/ssc/CMakeFiles/ssc.dir/core.cpp.o
[  9%] Building CXX object third_party/ssc/ssc/CMakeFiles/ssc.dir/sscapi.cpp.o
[  9%] Building CXX object third_party/ssc/ssc/CMakeFiles/ssc.dir/vartab.cpp.o
[  9%] Linking CXX static library ../../../Products/ssc.a
/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/ar qc ../../../Products/ssc.a CMakeFiles/ssc.dir/cmod_pvwattsv5.cpp.o CMakeFiles/ssc.dir/common.cpp.o CMakeFiles/ssc.dir/common_financial.cpp.o CMakeFiles/ssc.dir/core.cpp.o CMakeFiles/ssc.dir/sscapi.cpp.o CMakeFiles/ssc.dir/vartab.cpp.o
/nix/store/62zpnw69ylcfhcpy1di8152zlzmbls91-gcc-wrapper-13.3.0/bin/ranlib ../../../Products/ssc.a
[  9%] Built target ssc
[  9%] Building C object third_party/SQLite/CMakeFiles/sqlite.dir/sqlite3.c.o
[  9%] Linking C static library ../../Products/libsqlite.a
[  9%] Built target sqlite
[  9%] Building CXX object third_party/ObjexxFCL/CMakeFiles/objexx.dir/src/ObjexxFCL/command.cc.o
[  9%] Building CXX object third_party/ObjexxFCL/CMakeFiles/objexx.dir/src/ObjexxFCL/Cstring.cc.o
[ 10%] Building CXX object third_party/ObjexxFCL/CMakeFiles/objexx.dir/src/ObjexxFCL/environment.cc.o
[ 10%] Building CXX object third_party/ObjexxFCL/CMakeFiles/objexx.dir/src/ObjexxFCL/Index.cc.o
[ 10%] Building CXX object third_party/ObjexxFCL/CMakeFiles/objexx.dir/src/ObjexxFCL/IndexRange.cc.o
[ 10%] Building CXX object third_party/ObjexxFCL/CMakeFiles/objexx.dir/src/ObjexxFCL/IndexSlice.cc.o
[ 10%] Building CXX object third_party/ObjexxFCL/CMakeFiles/objexx.dir/src/ObjexxFCL/numeric.cc.o
[ 10%] Building CXX object third_party/ObjexxFCL/CMakeFiles/objexx.dir/src/ObjexxFCL/random.cc.o
[ 11%] Building CXX object third_party/ObjexxFCL/CMakeFiles/objexx.dir/src/ObjexxFCL/string.functions.cc.o
[ 11%] Building CXX object third_party/ObjexxFCL/CMakeFiles/objexx.dir/src/ObjexxFCL/time.cc.o
[ 11%] Linking CXX static library ../../Products/libobjexx.a
[ 11%] Built target objexx
[ 11%] Building C object third_party/BCVTB/CMakeFiles/bcvtb.dir/utilSocket.c.o
[ 11%] Building C object third_party/BCVTB/CMakeFiles/bcvtb.dir/utilXml.c.o
[ 12%] Linking C static library ../../Products/libbcvtb.a
[ 12%] Built target bcvtb
[ 12%] Building C object third_party/Expat/CMakeFiles/epexpat.dir/lib/xmlparse.c.o
[ 13%] Building C object third_party/Expat/CMakeFiles/epexpat.dir/lib/xmlrole.c.o
[ 13%] Building C object third_party/Expat/CMakeFiles/epexpat.dir/lib/xmltok.c.o
[ 13%] Building C object third_party/Expat/CMakeFiles/epexpat.dir/lib/xmltok_impl.c.o
[ 13%] Building C object third_party/Expat/CMakeFiles/epexpat.dir/lib/xmltok_ns.c.o
[ 13%] Linking C static library ../../Products/libepexpat.a
[ 13%] Built target epexpat
[ 13%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/adler32.c.o
[ 13%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/compress.c.o
[ 13%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/crc32.c.o
[ 14%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/deflate.c.o
[ 14%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/gzclose.c.o
[ 14%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/gzlib.c.o
[ 14%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/gzread.c.o
[ 14%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/gzwrite.c.o
[ 14%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/inflate.c.o
[ 15%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/infback.c.o
[ 15%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/inftrees.c.o
[ 15%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/inffast.c.o
[ 15%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/trees.c.o
[ 15%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/uncompr.c.o
[ 15%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/zutil.c.o
[ 16%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/contrib/minizip/ioapi.c.o
[ 16%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/contrib/minizip/unzip.c.o
[ 16%] Building C object third_party/zlib/CMakeFiles/miniziplib.dir/contrib/minizip/zip.c.o
[ 16%] Linking C static library ../../Products/libminiziplib.a
[ 16%] Built target miniziplib
[ 16%] Building C object third_party/FMI/CMakeFiles/epfmiimport.dir/main.c.o
[ 17%] Building C object third_party/FMI/CMakeFiles/epfmiimport.dir/fmumini.c.o
[ 17%] Building C object third_party/FMI/CMakeFiles/epfmiimport.dir/stack.c.o
[ 17%] Building C object third_party/FMI/CMakeFiles/epfmiimport.dir/util.c.o
[ 17%] Building C object third_party/FMI/CMakeFiles/epfmiimport.dir/xml_parser_cosim.c.o
[ 17%] Linking C static library ../../Products/libepfmiimport.a
[ 17%] Built target epfmiimport
[ 17%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/btdf.cpp.o
[ 18%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/CFSSurface.cpp.o
[ 18%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/CFSSystem.cpp.o
[ 18%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/coordsys3.cpp.o
[ 18%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/DElight2.cpp.o
[ 18%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/DElightManagerC.cpp.o
[ 18%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/DFcalcs.cpp.o
[ 19%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/DOE2dl.cpp.o
[ 19%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/ECM.cpp.o
[ 19%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/EPlus_DElight.cpp.o
[ 19%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/EPlus_ECM.cpp.o
[ 19%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/EPlus_Geom.cpp.o
[ 19%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/EPlus_Loaddata.cpp.o
[ 20%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/Geom.cpp.o
[ 20%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/GeomMesh.cpp.o
[ 20%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/helpers.cpp.o
[ 20%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/hemisphiral.cpp.o
[ 20%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/line2.cpp.o
[ 20%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/line3.cpp.o
[ 21%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/Loaddata.cpp.o
[ 21%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/matrix3.cpp.o
[ 21%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/NodeMesh2.cpp.o
[ 21%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/plane3.cpp.o
[ 21%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/point2.cpp.o
[ 21%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/point3.cpp.o
[ 22%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/poly2.cpp.o
[ 22%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/Radiosity.cpp.o
[ 22%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/Savedata.cpp.o
[ 22%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/SOL.cpp.o
[ 22%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/Struct.cpp.o
[ 22%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/TOOLS.cpp.o
[ 23%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/vector2.cpp.o
[ 23%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/vector3.cpp.o
[ 23%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/W4Lib.cpp.o
[ 23%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/WLCSurface.cpp.o
[ 23%] Building CXX object third_party/DElight/CMakeFiles/DElight.dir/WxTMY2.cpp.o
[ 23%] Linking CXX static library ../../Products/libDElight.a
[ 23%] Built target DElight
[ 23%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/bitstate.cc.o
[ 23%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/compile.cc.o
[ 23%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/dfa.cc.o
[ 23%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/filtered_re2.cc.o
[ 23%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/mimics_pcre.cc.o
[ 24%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/nfa.cc.o
[ 24%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/onepass.cc.o
[ 24%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/parse.cc.o
[ 24%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/perl_groups.cc.o
[ 24%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/prefilter.cc.o
[ 24%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/prefilter_tree.cc.o
[ 25%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/prog.cc.o
[ 25%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/re2.cc.o
[ 25%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/regexp.cc.o
[ 25%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/set.cc.o
[ 25%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/simplify.cc.o
[ 25%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/stringpiece.cc.o
[ 26%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/tostring.cc.o
[ 26%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/unicode_casefold.cc.o
[ 26%] Building CXX object third_party/re2/CMakeFiles/re2.dir/re2/unicode_groups.cc.o
[ 26%] Building CXX object third_party/re2/CMakeFiles/re2.dir/util/rune.cc.o
[ 26%] Building CXX object third_party/re2/CMakeFiles/re2.dir/util/strutil.cc.o
[ 26%] Linking CXX static library ../../Products/libre2.a
[ 26%] Built target re2
[ 26%] Building CXX object third_party/fmt-8.0.1/CMakeFiles/fmt.dir/src/format.cc.o
[ 27%] Building CXX object third_party/fmt-8.0.1/CMakeFiles/fmt.dir/src/os.cc.o
[ 27%] Linking CXX static library ../../Products/libfmt.a
[ 27%] Built target fmt
[ 27%] Building CXX object third_party/cpgfunctionEP/CMakeFiles/cpgfunctionEP.dir/src/blas.cpp.o
[ 27%] Building CXX object third_party/cpgfunctionEP/CMakeFiles/cpgfunctionEP.dir/src/boreholes.cpp.o
[ 27%] Building CXX object third_party/cpgfunctionEP/CMakeFiles/cpgfunctionEP.dir/src/coordinates.cpp.o
[ 27%] Building CXX object third_party/cpgfunctionEP/CMakeFiles/cpgfunctionEP.dir/src/gfunction.cpp.o
[ 27%] Building CXX object third_party/cpgfunctionEP/CMakeFiles/cpgfunctionEP.dir/src/heat_transfer.cpp.o
[ 28%] Building CXX object third_party/cpgfunctionEP/CMakeFiles/cpgfunctionEP.dir/src/interpolation.cpp.o
[ 28%] Building CXX object third_party/cpgfunctionEP/CMakeFiles/cpgfunctionEP.dir/src/lu.cpp.o
[ 28%] Building CXX object third_party/cpgfunctionEP/CMakeFiles/cpgfunctionEP.dir/src/segments.cpp.o
[ 28%] Building CXX object third_party/cpgfunctionEP/CMakeFiles/cpgfunctionEP.dir/src/statistics.cpp.o
[ 28%] Building CXX object third_party/cpgfunctionEP/CMakeFiles/cpgfunctionEP.dir/src/utilities.cpp.o
[ 28%] Linking CXX static library ../../Products/libcpgfunctionEP.a
[ 28%] Built target cpgfunctionEP
[ 28%] Building CXX object third_party/kiva/src/libkiva/CMakeFiles/libkiva.dir/Aggregator.cpp.o
[ 28%] Building CXX object third_party/kiva/src/libkiva/CMakeFiles/libkiva.dir/Algorithms.cpp.o
[ 28%] Building CXX object third_party/kiva/src/libkiva/CMakeFiles/libkiva.dir/Cell.cpp.o
[ 29%] Building CXX object third_party/kiva/src/libkiva/CMakeFiles/libkiva.dir/Domain.cpp.o
[ 29%] Building CXX object third_party/kiva/src/libkiva/CMakeFiles/libkiva.dir/Errors.cpp.o
[ 29%] Building CXX object third_party/kiva/src/libkiva/CMakeFiles/libkiva.dir/Foundation.cpp.o
[ 29%] Building CXX object third_party/kiva/src/libkiva/CMakeFiles/libkiva.dir/Functions.cpp.o
[ 29%] Building CXX object third_party/kiva/src/libkiva/CMakeFiles/libkiva.dir/Geometry.cpp.o
[ 29%] Building CXX object third_party/kiva/src/libkiva/CMakeFiles/libkiva.dir/Ground.cpp.o
[ 30%] Building CXX object third_party/kiva/src/libkiva/CMakeFiles/libkiva.dir/Instance.cpp.o
[ 30%] Building CXX object third_party/kiva/src/libkiva/CMakeFiles/libkiva.dir/Mesher.cpp.o
[ 30%] Linking CXX static library ../../libkiva.a
[ 30%] Built target libkiva
[ 30%] Building C object third_party/FMUParser/CMakeFiles/parser.dir/parser.c.o
[ 30%] Building C object third_party/FMUParser/CMakeFiles/parser.dir/fmumini.c.o
[ 30%] Building C object third_party/FMUParser/CMakeFiles/parser.dir/stack.c.o
[ 31%] Building C object third_party/FMUParser/CMakeFiles/parser.dir/util.c.o
[ 31%] Building C object third_party/FMUParser/CMakeFiles/parser.dir/xml_parser_cosim.c.o
[ 31%] Linking C executable ../../Products/parser
[ 31%] Built target parser
[ 31%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/CommonWavelengths.cpp.o
[ 32%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/Hemispherical2DIntegrator.cpp.o
[ 32%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/IntegratorStrategy.cpp.o
[ 32%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/Interpolation2D.cpp.o
[ 32%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/LinearSolver.cpp.o
[ 32%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/MatrixSeries.cpp.o
[ 32%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/Polynom.cpp.o
[ 33%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/PolynomialFit.cpp.o
[ 33%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/Series.cpp.o
[ 33%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/SquareMatrix.cpp.o
[ 33%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/State.cpp.o
[ 33%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/Table2DInterpolators.cpp.o
[ 33%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/WavelengthRange.cpp.o
[ 34%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Common/src/WavelengthSpectrum.cpp.o
[ 34%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Gases/src/Gas.cpp.o
[ 34%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Gases/src/GasCreator.cpp.o
[ 34%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Gases/src/GasData.cpp.o
[ 34%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Gases/src/GasItem.cpp.o
[ 34%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Gases/src/GasProperties.cpp.o
[ 35%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Gases/src/GasSetting.cpp.o
[ 35%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Viewer/src/Geometry2D.cpp.o
[ 35%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Viewer/src/Geometry2DBeam.cpp.o
[ 35%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Viewer/src/Point2D.cpp.o
[ 35%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Viewer/src/PolarPoint2D.cpp.o
[ 35%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Viewer/src/Segment2D.cpp.o
[ 36%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Viewer/src/ViewSegment2D.cpp.o
[ 36%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/BaseIGULayer.cpp.o
[ 36%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/BaseLayer.cpp.o
[ 36%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/BaseShade.cpp.o
[ 36%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/CMASettings.cpp.o
[ 36%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/CMAWindow.cpp.o
[ 37%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/DeflectionData.cpp.o
[ 37%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/DeflectionFromCurves.cpp.o
[ 37%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/EffectiveOpenness.cpp.o
[ 37%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/Environment.cpp.o
[ 37%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/Environments.cpp.o
[ 37%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/Frame.cpp.o
[ 38%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/HeatFlowBalance.cpp.o
[ 38%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/IGU.cpp.o
[ 38%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/IGUEN673.cpp.o
[ 38%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/IGUGapDeflection.cpp.o
[ 38%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/IGUGapLayer.cpp.o
[ 38%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/IGUSolidDeflection.cpp.o
[ 39%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/IGUSolidLayer.cpp.o
[ 39%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/IGUVentilatedGapLayer.cpp.o
[ 39%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/IndoorEnvironment.cpp.o
[ 39%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/LayerInterfaces.cpp.o
[ 39%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/Layers.cpp.o
[ 39%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/NonLinearSolver.cpp.o
[ 40%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/NusseltNumber.cpp.o
[ 40%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/OutdoorEnvironment.cpp.o
[ 40%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/PermeabilityFactor.cpp.o
[ 40%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/SimpleIGU.cpp.o
[ 40%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/SingleSystem.cpp.o
[ 40%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/SupportPillar.cpp.o
[ 41%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/Surface.cpp.o
[ 41%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/System.cpp.o
[ 41%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/WholeWindow.cpp.o
[ 41%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Tarcog/src/WindowVision.cpp.o
[ 41%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/Chromogenics/src/ThermochromicSurface.cpp.o
[ 41%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SpectralAveraging/src/AngularMeasurements.cpp.o
[ 42%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SpectralAveraging/src/AngularProperties.cpp.o
[ 42%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SpectralAveraging/src/AngularSpectralSample.cpp.o
[ 42%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SpectralAveraging/src/MeasuredSampleData.cpp.o
[ 42%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SpectralAveraging/src/NIRRatio.cpp.o
[ 42%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SpectralAveraging/src/SpectralSample.cpp.o
[ 42%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SpectralAveraging/src/SpectrumFunctions.cpp.o
[ 43%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/BSDFDirections.cpp.o
[ 43%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/BSDFIntegrator.cpp.o
[ 43%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/BSDFLayer.cpp.o
[ 43%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/BSDFLayerMaker.cpp.o
[ 43%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/BSDFPatch.cpp.o
[ 43%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/BSDFPhiAngles.cpp.o
[ 44%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/BSDFPhiLimits.cpp.o
[ 44%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/BSDFThetaLimits.cpp.o
[ 44%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/BaseCell.cpp.o
[ 44%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/BeamDirection.cpp.o
[ 44%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/ColorProperties.cpp.o
[ 44%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/DirectionalDiffuseBSDFLayer.cpp.o
[ 45%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/DirectionalDiffuseCell.cpp.o
[ 45%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/FlatCellDescription.cpp.o
[ 45%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/LayerSingleComponent.cpp.o
[ 45%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/Material.cpp.o
[ 45%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/MaterialDescription.cpp.o
[ 45%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/OpticalSurface.cpp.o
[ 46%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/PerforatedCell.cpp.o
[ 46%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/PerforatedCellDescription.cpp.o
[ 46%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/PhotovoltaicLayer.cpp.o
[ 46%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/ScatteringLayer.cpp.o
[ 46%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/SpecularBSDFLayer.cpp.o
[ 46%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/SpecularCell.cpp.o
[ 47%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/SpecularCellDescription.cpp.o
[ 47%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/SpecularLayer.cpp.o
[ 47%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/UniformDiffuseBSDFLayer.cpp.o
[ 47%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/UniformDiffuseCell.cpp.o
[ 47%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/VenetianCell.cpp.o
[ 47%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/VenetianCellDescription.cpp.o
[ 48%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/VenetianSlat.cpp.o
[ 48%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/WovenCell.cpp.o
[ 48%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/SingleLayerOptics/src/WovenCellDescription.cpp.o
[ 48%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/AbsorptancesMultiPane.cpp.o
[ 48%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/AbsorptancesMultiPaneBSDF.cpp.o
[ 48%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/EquivalentBSDFLayer.cpp.o
[ 49%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/EquivalentBSDFLayerSingleBand.cpp.o
[ 49%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/EquivalentLayerSingleComponent.cpp.o
[ 49%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/EquivalentLayerSingleComponentMW.cpp.o
[ 49%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/EquivalentScatteringLayer.cpp.o
[ 49%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/MultiLayerInterRef.cpp.o
[ 49%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/MultiLayerInterRefSingleComponent.cpp.o
[ 50%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/MultiLayerScattered.cpp.o
[ 50%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/MultiLayerSingleComponent.cpp.o
[ 50%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/MultiPaneBSDF.cpp.o
[ 50%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/MultiPanePhotovoltaic.cpp.o
[ 50%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/MultiPaneSampleData.cpp.o
[ 50%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/MultiPaneSpectralSample.cpp.o
[ 51%] Building CXX object third_party/Windows-CalcEngine/CMakeFiles/Windows-CalcEngine.dir/src/MultiLayerOptics/src/MultiPaneSpecular.cpp.o
[ 51%] Linking CXX static library ../../Products/libWindows-CalcEngine.a
[ 51%] Built target Windows-CalcEngine
[ 51%] Built target btwxt_interface
[ 51%] Built target courierr
[ 51%] Building CXX object third_party/btwxt/src/CMakeFiles/btwxt.dir/regular-grid-interpolator-implementation.cpp.o
[ 51%] Building CXX object third_party/btwxt/src/CMakeFiles/btwxt.dir/regular-grid-interpolator.cpp.o
[ 51%] Building CXX object third_party/btwxt/src/CMakeFiles/btwxt.dir/grid-axis.cpp.o
[ 51%] Linking CXX static library ../../../Products/libbtwxt.a
[ 51%] Built target btwxt
[ 51%] Building C object third_party/penumbra/vendor/CMakeFiles/tess2.dir/libtess2/Source/bucketalloc.c.o
[ 51%] Building C object third_party/penumbra/vendor/CMakeFiles/tess2.dir/libtess2/Source/dict.c.o
[ 52%] Building C object third_party/penumbra/vendor/CMakeFiles/tess2.dir/libtess2/Source/geom.c.o
[ 52%] Building C object third_party/penumbra/vendor/CMakeFiles/tess2.dir/libtess2/Source/mesh.c.o
[ 52%] Building C object third_party/penumbra/vendor/CMakeFiles/tess2.dir/libtess2/Source/priorityq.c.o
[ 52%] Building C object third_party/penumbra/vendor/CMakeFiles/tess2.dir/libtess2/Source/sweep.c.o
[ 52%] Building C object third_party/penumbra/vendor/CMakeFiles/tess2.dir/libtess2/Source/tess.c.o
[ 52%] Linking C static library ../../../Products/libtess2.a
[ 52%] Built target tess2
[ 52%] Building C object third_party/penumbra/vendor/glad/CMakeFiles/glad.dir/src/glad.c.o
[ 52%] Linking C static library ../../../../Products/libglad.a
[ 52%] Built target glad
[ 53%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/context.c.o
[ 53%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/init.c.o
[ 53%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/input.c.o
[ 53%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/monitor.c.o
[ 53%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/vulkan.c.o
[ 53%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/window.c.o
[ 54%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/x11_init.c.o
[ 54%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/x11_monitor.c.o
[ 54%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/x11_window.c.o
[ 54%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/xkb_unicode.c.o
[ 54%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/posix_time.c.o
[ 54%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/posix_thread.c.o
[ 55%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/glx_context.c.o
[ 55%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/egl_context.c.o
[ 55%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/osmesa_context.c.o
[ 55%] Building C object third_party/penumbra/vendor/glfw/src/CMakeFiles/glfw.dir/linux_joystick.c.o
[ 55%] Linking C static library ../../../../../Products/libglfw3.a
[ 55%] Built target glfw
[ 55%] Building CXX object third_party/penumbra/src/CMakeFiles/penumbra.dir/gl/context.cpp.o
[ 55%] Building CXX object third_party/penumbra/src/CMakeFiles/penumbra.dir/gl/model.cpp.o
[ 55%] Building CXX object third_party/penumbra/src/CMakeFiles/penumbra.dir/gl/program.cpp.o
[ 56%] Building CXX object third_party/penumbra/src/CMakeFiles/penumbra.dir/gl/shader.cpp.o
[ 56%] Building CXX object third_party/penumbra/src/CMakeFiles/penumbra.dir/penumbra-implementation.cpp.o
[ 56%] Building CXX object third_party/penumbra/src/CMakeFiles/penumbra.dir/penumbra.cpp.o
[ 56%] Building CXX object third_party/penumbra/src/CMakeFiles/penumbra.dir/sun.cpp.o
[ 56%] Building CXX object third_party/penumbra/src/CMakeFiles/penumbra.dir/surface-implementation.cpp.o
[ 56%] Building CXX object third_party/penumbra/src/CMakeFiles/penumbra.dir/surface.cpp.o
[ 57%] Linking CXX static library ../../../Products/libpenumbra.a
[ 57%] Built target penumbra
[ 57%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/ashrae205.cpp.o
[ 57%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/error_handling_tk205.cpp.o
[ 57%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0001.cpp.o
[ 58%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0001_factory.cpp.o
[ 58%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0002.cpp.o
[ 58%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0002_factory.cpp.o
[ 58%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0003.cpp.o
[ 58%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0003_factory.cpp.o
[ 58%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0004.cpp.o
[ 59%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0004_factory.cpp.o
[ 59%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0005.cpp.o
[ 59%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0005_factory.cpp.o
[ 59%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0006.cpp.o
[ 59%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0006_factory.cpp.o
[ 59%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0007.cpp.o
[ 60%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0007_factory.cpp.o
[ 60%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs_instance_factory.cpp.o
[ 60%] Linking CXX static library ../../../Products/liblibtk205.a
[ 60%] Built target libtk205
[ 60%] Building CXX object idd/CMakeFiles/generate_embeddable_epJSON_schema.dir/embedded/generate_embeddable_epJSON_schema.cpp.o
[ 60%] Linking CXX executable scripts/generate_embeddable_epJSON_schema
[ 60%] Built target generate_embeddable_epJSON_schema
[ 60%] Generating ../Products/Energy+.schema.epJSON
Generating the epJSON schema!
[ 61%] Generating embedded/EmbeddedEpJSONSchema.cc
scripts/generate_embeddable_epJSON_schema: IFUNC symbol 'wcslen' referenced in '/nix/store/kgmfgzb90h658xg0i7mxh9wgyx0nrqac-gcc-13.3.0-lib/lib/libstdc++.so.6' is defined in the executable and creates an unsatisfiable circular dependency.
make[2]: *** [idd/CMakeFiles/embedded_epjson_source.dir/build.make:75: idd/embedded/EmbeddedEpJSONSchema.cc] Error 127
make[1]: *** [CMakeFiles/Makefile2:1841: idd/CMakeFiles/embedded_epjson_source.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
error: builder for '/nix/store/xz1cf0r4nljffzn0l3fyn5538dbn30q8-energyplus-24.1.0.drv' failed with exit code 2;
       last 25 log lines:
       > [ 58%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0002.cpp.o
       > [ 58%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0002_factory.cpp.o
       > [ 58%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0003.cpp.o
       > [ 58%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0003_factory.cpp.o
       > [ 58%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0004.cpp.o
       > [ 59%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0004_factory.cpp.o
       > [ 59%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0005.cpp.o
       > [ 59%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0005_factory.cpp.o
       > [ 59%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0006.cpp.o
       > [ 59%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0006_factory.cpp.o
       > [ 59%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0007.cpp.o
       > [ 60%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs0007_factory.cpp.o
       > [ 60%] Building CXX object third_party/libtk205/src/CMakeFiles/libtk205.dir/rs_instance_factory.cpp.o
       > [ 60%] Linking CXX static library ../../../Products/liblibtk205.a
       > [ 60%] Built target libtk205
       > [ 60%] Building CXX object idd/CMakeFiles/generate_embeddable_epJSON_schema.dir/embedded/generate_embeddable_epJSON_schema.cpp.o
       > [ 60%] Linking CXX executable scripts/generate_embeddable_epJSON_schema
       > [ 60%] Built target generate_embeddable_epJSON_schema
       > [ 60%] Generating ../Products/Energy+.schema.epJSON
       > Generating the epJSON schema!
       > [ 61%] Generating embedded/EmbeddedEpJSONSchema.cc
       > scripts/generate_embeddable_epJSON_schema: IFUNC symbol 'wcslen' referenced in '/nix/store/kgmfgzb90h658xg0i7mxh9wgyx0nrqac-gcc-13.3.0-lib/lib/libstdc++.so.6' is defined in the executable and creates an unsatisfiable circular dependency.
       > make[2]: *** [idd/CMakeFiles/embedded_epjson_source.dir/build.make:75: idd/embedded/EmbeddedEpJSONSchema.cc] Error 127
       > make[1]: *** [CMakeFiles/Makefile2:1841: idd/CMakeFiles/embedded_epjson_source.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/xz1cf0r4nljffzn0l3fyn5538dbn30q8-energyplus-24.1.0.drv'.
```
I'm not sure how to resolve that. I asked around other people that are far more talented than I am but noone really had ideas. At this point I'm just putting this out here and leaving it as is.
