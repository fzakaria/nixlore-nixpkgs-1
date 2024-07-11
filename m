From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.4.1 -> 1.5.0
Date: Thu, 11 Jul 2024 11:28:53 +0000
Message-ID: <326187.c2222685987@nixpkgs.nixlore.dev>
In-Reply-To: <326187@nixpkgs.nixlore.dev>
References: <326187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326187#issuecomment-2222685987
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running `nom build .#zathura` on aarch64-darwin but `meson-1.5.0` failed to build

Log
```console
$ nix log /nix/store/07kpv59hb5pdqb9hxz9dbw2nhqprrqsa-meson-1.5.0.drv
sourcing setup hook '/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/nix-support/setup-hook'
sourcing setup hook '/nix/store/hppd9597lmqjpm8fghq2b3j4l266i5al-wrap-python-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/kpp47209hanx6c9s2zwrjp75qvz1rgz4-make-shell-wrapper-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/vmx9nl5r7gcnb49jf4z1wiakh3pxwjh9-die-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/iipndksiwnqlb9xnrrxsy71ih0fvc588-ensure-newer-sources-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/xjlw2mz6qxhxp89gyxqsr3m8gbwsg4vk-python-remove-tests-dir-hook/nix-support/setup-hook'
Sourcing python-remove-tests-dir-hook
sourcing setup hook '/nix/store/nypi2cg7kxqsxxiwzbg164s6r1khipnc-python-catch-conflicts-hook/nix-support/setup-hook'
Sourcing python-catch-conflicts-hook.sh
sourcing setup hook '/nix/store/jmnvw6ddynvdjprmyl655w2ffhihjijq-python-remove-bin-bytecode-hook/nix-support/setup-hook'
Sourcing python-remove-bin-bytecode-hook.sh
sourcing setup hook '/nix/store/g15m5ds6655yhhc679c6lxly8hrndpr1-setuptools-build-hook/nix-support/setup-hook'
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
sourcing setup hook '/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/nix-support/setup-hook'
sourcing setup hook '/nix/store/idwf4a8q4k5ygxkmhcacbg822jq5vg6z-pypa-install-hook/nix-support/setup-hook'
Sourcing pypa-install-hook
Using pypaInstallPhase
sourcing setup hook '/nix/store/m0ki6x9wkb3yik164j82wwb9if0awkjk-python-imports-check-hook.sh/nix-support/setup-hook'
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
sourcing setup hook '/nix/store/8kln5q47f2l8r98mfpjkwbs2d9gczg4b-python-namespaces-hook.sh/nix-support/setup-hook'
Sourcing python-namespaces-hook
sourcing setup hook '/nix/store/q3agj2r4w8qbiz5g009ph4jypdqqg3jg-python-output-dist-hook/nix-support/setup-hook'
Sourcing python-catch-conflicts-hook.sh
sourcing setup hook '/nix/store/x93pd7j6ainl9x18y6va4gyx27i6hpw7-install-shell-files/nix-support/setup-hook'
sourcing setup hook '/nix/store/bvy00b70fhbk184fy5dvlgah2gych99v-setuptools-check-hook/nix-support/setup-hook'
Sourcing setuptools-check-hook
sourcing setup hook '/nix/store/izd26v14c1na84agdax2cf50gf5wjnm1-ninja-1.12.1/nix-support/setup-hook'
sourcing setup hook '/nix/store/yqymqwm8aj9vv3hblwi6297yx0fw7fjz-pkg-config-wrapper-0.29.2/nix-support/setup-hook'
sourcing setup hook '/nix/store/n6bpppyz7lcmv00ls396pmsjv64bf98q-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/hq4r4k5ksh4sipmmrkn0p7kqbpn6crdc-sdkroot-11.0/nix-support/setup-hook'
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
sourcing setup hook '/nix/store/h2wfbsg4qbdcl8457l1l41lscxb2y1c2-clang-wrapper-16.0.6/nix-support/setup-hook'
sourcing setup hook '/nix/store/89gx9p3653mhx78r9g6c483llz0bksji-cctools-binutils-darwin-wrapper-973.0.1/nix-support/setup-hook'
sourcing setup hook '/nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/nix-support/setup-hook'
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/hppd9597lmqjpm8fghq2b3j4l266i5al-wrap-python-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/hppd9597lmqjpm8fghq2b3j4l266i5al-wrap-python-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/kpp47209hanx6c9s2zwrjp75qvz1rgz4-make-shell-wrapper-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/kpp47209hanx6c9s2zwrjp75qvz1rgz4-make-shell-wrapper-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/vmx9nl5r7gcnb49jf4z1wiakh3pxwjh9-die-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/vmx9nl5r7gcnb49jf4z1wiakh3pxwjh9-die-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/iipndksiwnqlb9xnrrxsy71ih0fvc588-ensure-newer-sources-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/iipndksiwnqlb9xnrrxsy71ih0fvc588-ensure-newer-sources-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/xjlw2mz6qxhxp89gyxqsr3m8gbwsg4vk-python-remove-tests-dir-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/xjlw2mz6qxhxp89gyxqsr3m8gbwsg4vk-python-remove-tests-dir-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/nypi2cg7kxqsxxiwzbg164s6r1khipnc-python-catch-conflicts-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/nypi2cg7kxqsxxiwzbg164s6r1khipnc-python-catch-conflicts-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/jmnvw6ddynvdjprmyl655w2ffhihjijq-python-remove-bin-bytecode-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/jmnvw6ddynvdjprmyl655w2ffhihjijq-python-remove-bin-bytecode-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/g15m5ds6655yhhc679c6lxly8hrndpr1-setuptools-build-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/g15m5ds6655yhhc679c6lxly8hrndpr1-setuptools-build-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/1pslb7lqp6l2dac607jb82pjm6hzcgy3-python3.12-setuptools-70.0.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/1pslb7lqp6l2dac607jb82pjm6hzcgy3-python3.12-setuptools-70.0.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/51wp09xjwmx969hfnz4q2abnsm5xl174-python3.12-wheel-0.43.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/51wp09xjwmx969hfnz4q2abnsm5xl174-python3.12-wheel-0.43.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/idwf4a8q4k5ygxkmhcacbg822jq5vg6z-pypa-install-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/idwf4a8q4k5ygxkmhcacbg822jq5vg6z-pypa-install-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/v5vz8sf411z346p3m8r6fh9s75r8qxrc-python3.12-installer-0.7.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/v5vz8sf411z346p3m8r6fh9s75r8qxrc-python3.12-installer-0.7.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/m0ki6x9wkb3yik164j82wwb9if0awkjk-python-imports-check-hook.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/m0ki6x9wkb3yik164j82wwb9if0awkjk-python-imports-check-hook.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/8kln5q47f2l8r98mfpjkwbs2d9gczg4b-python-namespaces-hook.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/8kln5q47f2l8r98mfpjkwbs2d9gczg4b-python-namespaces-hook.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/q3agj2r4w8qbiz5g009ph4jypdqqg3jg-python-output-dist-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/q3agj2r4w8qbiz5g009ph4jypdqqg3jg-python-output-dist-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/x93pd7j6ainl9x18y6va4gyx27i6hpw7-install-shell-files
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/x93pd7j6ainl9x18y6va4gyx27i6hpw7-install-shell-files
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/bvy00b70fhbk184fy5dvlgah2gych99v-setuptools-check-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/bvy00b70fhbk184fy5dvlgah2gych99v-setuptools-check-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/izd26v14c1na84agdax2cf50gf5wjnm1-ninja-1.12.1
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/izd26v14c1na84agdax2cf50gf5wjnm1-ninja-1.12.1
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/yqymqwm8aj9vv3hblwi6297yx0fw7fjz-pkg-config-wrapper-0.29.2
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/yqymqwm8aj9vv3hblwi6297yx0fw7fjz-pkg-config-wrapper-0.29.2
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/n6bpppyz7lcmv00ls396pmsjv64bf98q-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/n6bpppyz7lcmv00ls396pmsjv64bf98q-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/hq4r4k5ksh4sipmmrkn0p7kqbpn6crdc-sdkroot-11.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/hq4r4k5ksh4sipmmrkn0p7kqbpn6crdc-sdkroot-11.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/h2wfbsg4qbdcl8457l1l41lscxb2y1c2-clang-wrapper-16.0.6
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/h2wfbsg4qbdcl8457l1l41lscxb2y1c2-clang-wrapper-16.0.6
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/89gx9p3653mhx78r9g6c483llz0bksji-cctools-binutils-darwin-wrapper-973.0.1
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/89gx9p3653mhx78r9g6c483llz0bksji-cctools-binutils-darwin-wrapper-973.0.1
calling 'envHostHostHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/irww0s1gf0p5jd073warvvpiiyc2fh2q-libcxx-16.0.6-dev
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/irww0s1gf0p5jd073warvvpiiyc2fh2q-libcxx-16.0.6-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/irww0s1gf0p5jd073warvvpiiyc2fh2q-libcxx-16.0.6-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/irww0s1gf0p5jd073warvvpiiyc2fh2q-libcxx-16.0.6-dev
calling 'envHostHostHook' function hook 'addPythonPath' /nix/store/irww0s1gf0p5jd073warvvpiiyc2fh2q-libcxx-16.0.6-dev
calling 'envHostHostHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6
calling 'envHostHostHook' function hook 'addPythonPath' /nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6
calling 'envHostHostHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/kway87lvzg0xf7w0xx76jg924jq6i1ih-compiler-rt-libc-16.0.6-dev
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/kway87lvzg0xf7w0xx76jg924jq6i1ih-compiler-rt-libc-16.0.6-dev
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/kway87lvzg0xf7w0xx76jg924jq6i1ih-compiler-rt-libc-16.0.6-dev
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kway87lvzg0xf7w0xx76jg924jq6i1ih-compiler-rt-libc-16.0.6-dev
calling 'envHostHostHook' function hook 'addPythonPath' /nix/store/kway87lvzg0xf7w0xx76jg924jq6i1ih-compiler-rt-libc-16.0.6-dev
calling 'envHostHostHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/yy3farvv3kj0rz7d6aa6fsdycqqsc92n-compiler-rt-libc-16.0.6
calling 'envHostHostHook' function hook 'sdkRootHook' /nix/store/yy3farvv3kj0rz7d6aa6fsdycqqsc92n-compiler-rt-libc-16.0.6
calling 'envHostHostHook' function hook 'ccWrapper_addCVars' /nix/store/yy3farvv3kj0rz7d6aa6fsdycqqsc92n-compiler-rt-libc-16.0.6
calling 'envHostHostHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/yy3farvv3kj0rz7d6aa6fsdycqqsc92n-compiler-rt-libc-16.0.6
calling 'envHostHostHook' function hook 'addPythonPath' /nix/store/yy3farvv3kj0rz7d6aa6fsdycqqsc92n-compiler-rt-libc-16.0.6
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/cvzq6ag5z4q6zf5ffqpl7xjlr61xjqcj-zlib-1.3.1-dev
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/cvzq6ag5z4q6zf5ffqpl7xjlr61xjqcj-zlib-1.3.1-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/cvzq6ag5z4q6zf5ffqpl7xjlr61xjqcj-zlib-1.3.1-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cvzq6ag5z4q6zf5ffqpl7xjlr61xjqcj-zlib-1.3.1-dev
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/cvzq6ag5z4q6zf5ffqpl7xjlr61xjqcj-zlib-1.3.1-dev
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/pcck47s7xya6igripvvf96id9vc3dyzl-zlib-1.3.1
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/pcck47s7xya6igripvvf96id9vc3dyzl-zlib-1.3.1
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/pcck47s7xya6igripvvf96id9vc3dyzl-zlib-1.3.1
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pcck47s7xya6igripvvf96id9vc3dyzl-zlib-1.3.1
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/pcck47s7xya6igripvvf96id9vc3dyzl-zlib-1.3.1
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/5383szlp050b0b82idqpa2cdz1ds62r7-apple-framework-AppKit-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/5383szlp050b0b82idqpa2cdz1ds62r7-apple-framework-AppKit-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/5383szlp050b0b82idqpa2cdz1ds62r7-apple-framework-AppKit-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/5383szlp050b0b82idqpa2cdz1ds62r7-apple-framework-AppKit-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/5383szlp050b0b82idqpa2cdz1ds62r7-apple-framework-AppKit-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/75bw3q7ky1klc3gbl12bz07llw7w86yh-apple-framework-ApplicationServices-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/75bw3q7ky1klc3gbl12bz07llw7w86yh-apple-framework-ApplicationServices-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/75bw3q7ky1klc3gbl12bz07llw7w86yh-apple-framework-ApplicationServices-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/75bw3q7ky1klc3gbl12bz07llw7w86yh-apple-framework-ApplicationServices-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/75bw3q7ky1klc3gbl12bz07llw7w86yh-apple-framework-ApplicationServices-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/wagah3rq03navkrv02yxxqx7isd5hhlp-apple-framework-ColorSync-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/wagah3rq03navkrv02yxxqx7isd5hhlp-apple-framework-ColorSync-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/wagah3rq03navkrv02yxxqx7isd5hhlp-apple-framework-ColorSync-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/wagah3rq03navkrv02yxxqx7isd5hhlp-apple-framework-ColorSync-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/wagah3rq03navkrv02yxxqx7isd5hhlp-apple-framework-ColorSync-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/4rgrx7b55y1khqpq5zzjlbwadybnrjnh-libobjc-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/4rgrx7b55y1khqpq5zzjlbwadybnrjnh-libobjc-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/4rgrx7b55y1khqpq5zzjlbwadybnrjnh-libobjc-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/4rgrx7b55y1khqpq5zzjlbwadybnrjnh-libobjc-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/4rgrx7b55y1khqpq5zzjlbwadybnrjnh-libobjc-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/dq1mi9v66pc0pakd3g2dw52pg7s7bj0w-apple-framework-CoreGraphics-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/dq1mi9v66pc0pakd3g2dw52pg7s7bj0w-apple-framework-CoreGraphics-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/dq1mi9v66pc0pakd3g2dw52pg7s7bj0w-apple-framework-CoreGraphics-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dq1mi9v66pc0pakd3g2dw52pg7s7bj0w-apple-framework-CoreGraphics-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/dq1mi9v66pc0pakd3g2dw52pg7s7bj0w-apple-framework-CoreGraphics-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/javci47q5i4qjrnhxnachmq0dsmggpj8-apple-framework-IOKit-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/javci47q5i4qjrnhxnachmq0dsmggpj8-apple-framework-IOKit-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/javci47q5i4qjrnhxnachmq0dsmggpj8-apple-framework-IOKit-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/javci47q5i4qjrnhxnachmq0dsmggpj8-apple-framework-IOKit-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/javci47q5i4qjrnhxnachmq0dsmggpj8-apple-framework-IOKit-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/ccp42jqarrd80sx1v9sawbzfff6j3nyb-apple-framework-SystemConfiguration-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/ccp42jqarrd80sx1v9sawbzfff6j3nyb-apple-framework-SystemConfiguration-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/ccp42jqarrd80sx1v9sawbzfff6j3nyb-apple-framework-SystemConfiguration-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ccp42jqarrd80sx1v9sawbzfff6j3nyb-apple-framework-SystemConfiguration-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/ccp42jqarrd80sx1v9sawbzfff6j3nyb-apple-framework-SystemConfiguration-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/pad502s2wr9i9mr7hi8vcz559g17skbp-apple-framework-Security-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/pad502s2wr9i9mr7hi8vcz559g17skbp-apple-framework-Security-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/pad502s2wr9i9mr7hi8vcz559g17skbp-apple-framework-Security-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/pad502s2wr9i9mr7hi8vcz559g17skbp-apple-framework-Security-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/pad502s2wr9i9mr7hi8vcz559g17skbp-apple-framework-Security-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/zjpi782ksdibbmb61hpf3426xy9qinc8-apple-lib-libDER
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/zjpi782ksdibbmb61hpf3426xy9qinc8-apple-lib-libDER
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/zjpi782ksdibbmb61hpf3426xy9qinc8-apple-lib-libDER
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zjpi782ksdibbmb61hpf3426xy9qinc8-apple-lib-libDER
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/zjpi782ksdibbmb61hpf3426xy9qinc8-apple-lib-libDER
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/3jbjcq22nc9kf5k4nly1g6yzcic01b29-apple-framework-CoreServices-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/3jbjcq22nc9kf5k4nly1g6yzcic01b29-apple-framework-CoreServices-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/3jbjcq22nc9kf5k4nly1g6yzcic01b29-apple-framework-CoreServices-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/3jbjcq22nc9kf5k4nly1g6yzcic01b29-apple-framework-CoreServices-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/3jbjcq22nc9kf5k4nly1g6yzcic01b29-apple-framework-CoreServices-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/kggf2i6g2fh2ck36p4115ifsyl683m6r-apple-framework-CFNetwork-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/kggf2i6g2fh2ck36p4115ifsyl683m6r-apple-framework-CFNetwork-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/kggf2i6g2fh2ck36p4115ifsyl683m6r-apple-framework-CFNetwork-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/kggf2i6g2fh2ck36p4115ifsyl683m6r-apple-framework-CFNetwork-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/kggf2i6g2fh2ck36p4115ifsyl683m6r-apple-framework-CFNetwork-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/1li46qi6ysv8xi1g793pkqrm143j04wi-apple-framework-CoreAudio-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/1li46qi6ysv8xi1g793pkqrm143j04wi-apple-framework-CoreAudio-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/1li46qi6ysv8xi1g793pkqrm143j04wi-apple-framework-CoreAudio-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/1li46qi6ysv8xi1g793pkqrm143j04wi-apple-framework-CoreAudio-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/1li46qi6ysv8xi1g793pkqrm143j04wi-apple-framework-CoreAudio-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/78dlmfby8xfnahqfv2s0sqqrg1mdns3g-apple-framework-CoreAudioTypes-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/78dlmfby8xfnahqfv2s0sqqrg1mdns3g-apple-framework-CoreAudioTypes-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/78dlmfby8xfnahqfv2s0sqqrg1mdns3g-apple-framework-CoreAudioTypes-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/78dlmfby8xfnahqfv2s0sqqrg1mdns3g-apple-framework-CoreAudioTypes-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/78dlmfby8xfnahqfv2s0sqqrg1mdns3g-apple-framework-CoreAudioTypes-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/7bxhgrxmwkgpn8dvpv1dszffgdzk1syz-apple-framework-DiskArbitration-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/7bxhgrxmwkgpn8dvpv1dszffgdzk1syz-apple-framework-DiskArbitration-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/7bxhgrxmwkgpn8dvpv1dszffgdzk1syz-apple-framework-DiskArbitration-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/7bxhgrxmwkgpn8dvpv1dszffgdzk1syz-apple-framework-DiskArbitration-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/7bxhgrxmwkgpn8dvpv1dszffgdzk1syz-apple-framework-DiskArbitration-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/nnpjzq9apfb0nqgz1a0jjwpnyk5gxijp-apple-framework-NetFS-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/nnpjzq9apfb0nqgz1a0jjwpnyk5gxijp-apple-framework-NetFS-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/nnpjzq9apfb0nqgz1a0jjwpnyk5gxijp-apple-framework-NetFS-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/nnpjzq9apfb0nqgz1a0jjwpnyk5gxijp-apple-framework-NetFS-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/nnpjzq9apfb0nqgz1a0jjwpnyk5gxijp-apple-framework-NetFS-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/vyax3a23c8wfa2bifcv0carwrx479vrn-apple-framework-ServiceManagement-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/vyax3a23c8wfa2bifcv0carwrx479vrn-apple-framework-ServiceManagement-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/vyax3a23c8wfa2bifcv0carwrx479vrn-apple-framework-ServiceManagement-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/vyax3a23c8wfa2bifcv0carwrx479vrn-apple-framework-ServiceManagement-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/vyax3a23c8wfa2bifcv0carwrx479vrn-apple-framework-ServiceManagement-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/gwqj7cdi14abcpkwhn1nkmvmm1iv7wqf-apple-framework-CoreText-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/gwqj7cdi14abcpkwhn1nkmvmm1iv7wqf-apple-framework-CoreText-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/gwqj7cdi14abcpkwhn1nkmvmm1iv7wqf-apple-framework-CoreText-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/gwqj7cdi14abcpkwhn1nkmvmm1iv7wqf-apple-framework-CoreText-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/gwqj7cdi14abcpkwhn1nkmvmm1iv7wqf-apple-framework-CoreText-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/g8d8sa67r3xdz20dvqp1j498scffgh3x-apple-framework-ImageIO-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/g8d8sa67r3xdz20dvqp1j498scffgh3x-apple-framework-ImageIO-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/g8d8sa67r3xdz20dvqp1j498scffgh3x-apple-framework-ImageIO-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/g8d8sa67r3xdz20dvqp1j498scffgh3x-apple-framework-ImageIO-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/g8d8sa67r3xdz20dvqp1j498scffgh3x-apple-framework-ImageIO-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/d2ab4fzb4pf6rjkq3x5fn264yp746j7a-apple-framework-AudioToolbox-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/d2ab4fzb4pf6rjkq3x5fn264yp746j7a-apple-framework-AudioToolbox-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/d2ab4fzb4pf6rjkq3x5fn264yp746j7a-apple-framework-AudioToolbox-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/d2ab4fzb4pf6rjkq3x5fn264yp746j7a-apple-framework-AudioToolbox-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/d2ab4fzb4pf6rjkq3x5fn264yp746j7a-apple-framework-AudioToolbox-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/g2b5j181pv7xqdwrap2f71hdjmy0lqnj-apple-private-framework-AudioToolboxCore-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/g2b5j181pv7xqdwrap2f71hdjmy0lqnj-apple-private-framework-AudioToolboxCore-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/g2b5j181pv7xqdwrap2f71hdjmy0lqnj-apple-private-framework-AudioToolboxCore-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/g2b5j181pv7xqdwrap2f71hdjmy0lqnj-apple-private-framework-AudioToolboxCore-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/g2b5j181pv7xqdwrap2f71hdjmy0lqnj-apple-private-framework-AudioToolboxCore-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/dgma98i01lbhki4j9b8rqmblgg9731q8-apple-framework-Carbon-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/dgma98i01lbhki4j9b8rqmblgg9731q8-apple-framework-Carbon-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/dgma98i01lbhki4j9b8rqmblgg9731q8-apple-framework-Carbon-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/dgma98i01lbhki4j9b8rqmblgg9731q8-apple-framework-Carbon-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/dgma98i01lbhki4j9b8rqmblgg9731q8-apple-framework-Carbon-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/zdknnck576jxq872q6h71qmbdpbzpmy6-apple-framework-Foundation-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/zdknnck576jxq872q6h71qmbdpbzpmy6-apple-framework-Foundation-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/zdknnck576jxq872q6h71qmbdpbzpmy6-apple-framework-Foundation-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zdknnck576jxq872q6h71qmbdpbzpmy6-apple-framework-Foundation-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/zdknnck576jxq872q6h71qmbdpbzpmy6-apple-framework-Foundation-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/ssna25lc0hr06i2agmz4m21xx1lzwywk-apple-framework-Combine-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/ssna25lc0hr06i2agmz4m21xx1lzwywk-apple-framework-Combine-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/ssna25lc0hr06i2agmz4m21xx1lzwywk-apple-framework-Combine-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ssna25lc0hr06i2agmz4m21xx1lzwywk-apple-framework-Combine-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/ssna25lc0hr06i2agmz4m21xx1lzwywk-apple-framework-Combine-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/lxlpg4dwan442bg5927pzpicjwds5857-apple-framework-QuartzCore-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/lxlpg4dwan442bg5927pzpicjwds5857-apple-framework-QuartzCore-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/lxlpg4dwan442bg5927pzpicjwds5857-apple-framework-QuartzCore-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/lxlpg4dwan442bg5927pzpicjwds5857-apple-framework-QuartzCore-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/lxlpg4dwan442bg5927pzpicjwds5857-apple-framework-QuartzCore-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/29cv17vcxab5mhpd5qg5pq4vz99y45b6-apple-framework-CoreImage-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/29cv17vcxab5mhpd5qg5pq4vz99y45b6-apple-framework-CoreImage-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/29cv17vcxab5mhpd5qg5pq4vz99y45b6-apple-framework-CoreImage-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/29cv17vcxab5mhpd5qg5pq4vz99y45b6-apple-framework-CoreImage-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/29cv17vcxab5mhpd5qg5pq4vz99y45b6-apple-framework-CoreImage-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/7hglx691nyrda66mxl693v315szw4mcf-apple-framework-CoreVideo-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/7hglx691nyrda66mxl693v315szw4mcf-apple-framework-CoreVideo-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/7hglx691nyrda66mxl693v315szw4mcf-apple-framework-CoreVideo-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/7hglx691nyrda66mxl693v315szw4mcf-apple-framework-CoreVideo-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/7hglx691nyrda66mxl693v315szw4mcf-apple-framework-CoreVideo-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/6xjsddspxq912vrp3kir3bvn7gxjsmi6-apple-framework-IOSurface-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/6xjsddspxq912vrp3kir3bvn7gxjsmi6-apple-framework-IOSurface-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/6xjsddspxq912vrp3kir3bvn7gxjsmi6-apple-framework-IOSurface-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/6xjsddspxq912vrp3kir3bvn7gxjsmi6-apple-framework-IOSurface-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/6xjsddspxq912vrp3kir3bvn7gxjsmi6-apple-framework-IOSurface-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/8iy54f83n8i72iw6w5jgg795anib4hz6-apple-framework-Metal-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/8iy54f83n8i72iw6w5jgg795anib4hz6-apple-framework-Metal-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/8iy54f83n8i72iw6w5jgg795anib4hz6-apple-framework-Metal-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/8iy54f83n8i72iw6w5jgg795anib4hz6-apple-framework-Metal-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/8iy54f83n8i72iw6w5jgg795anib4hz6-apple-framework-Metal-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/rc0vb1wicaxr092qj6akpyj2crg9692k-apple-framework-OpenCL-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/rc0vb1wicaxr092qj6akpyj2crg9692k-apple-framework-OpenCL-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/rc0vb1wicaxr092qj6akpyj2crg9692k-apple-framework-OpenCL-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/rc0vb1wicaxr092qj6akpyj2crg9692k-apple-framework-OpenCL-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/rc0vb1wicaxr092qj6akpyj2crg9692k-apple-framework-OpenCL-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/ipvq1y8w6ayjvprc2kl9h3i3liwf8rcs-apple-framework-CoreMIDI-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/ipvq1y8w6ayjvprc2kl9h3i3liwf8rcs-apple-framework-CoreMIDI-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/ipvq1y8w6ayjvprc2kl9h3i3liwf8rcs-apple-framework-CoreMIDI-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/ipvq1y8w6ayjvprc2kl9h3i3liwf8rcs-apple-framework-CoreMIDI-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/ipvq1y8w6ayjvprc2kl9h3i3liwf8rcs-apple-framework-CoreMIDI-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/y9ph68jw4263395pj5bkpcffzps17ln5-apple-framework-AudioUnit-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/y9ph68jw4263395pj5bkpcffzps17ln5-apple-framework-AudioUnit-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/y9ph68jw4263395pj5bkpcffzps17ln5-apple-framework-AudioUnit-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/y9ph68jw4263395pj5bkpcffzps17ln5-apple-framework-AudioUnit-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/y9ph68jw4263395pj5bkpcffzps17ln5-apple-framework-AudioUnit-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/zkpr4maxjjimpk045sc1vxam7150l3ac-apple-framework-CloudKit-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/zkpr4maxjjimpk045sc1vxam7150l3ac-apple-framework-CloudKit-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/zkpr4maxjjimpk045sc1vxam7150l3ac-apple-framework-CloudKit-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zkpr4maxjjimpk045sc1vxam7150l3ac-apple-framework-CloudKit-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/zkpr4maxjjimpk045sc1vxam7150l3ac-apple-framework-CloudKit-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/hv0i7wzzl0yzsh4ya9r877ac1p6yspg1-apple-framework-CoreLocation-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/hv0i7wzzl0yzsh4ya9r877ac1p6yspg1-apple-framework-CoreLocation-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/hv0i7wzzl0yzsh4ya9r877ac1p6yspg1-apple-framework-CoreLocation-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/hv0i7wzzl0yzsh4ya9r877ac1p6yspg1-apple-framework-CoreLocation-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/hv0i7wzzl0yzsh4ya9r877ac1p6yspg1-apple-framework-CoreLocation-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/b9psy1vb2715ww6zs3crclj7fnfpqz5w-apple-framework-CoreData-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/b9psy1vb2715ww6zs3crclj7fnfpqz5w-apple-framework-CoreData-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/b9psy1vb2715ww6zs3crclj7fnfpqz5w-apple-framework-CoreData-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/b9psy1vb2715ww6zs3crclj7fnfpqz5w-apple-framework-CoreData-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/b9psy1vb2715ww6zs3crclj7fnfpqz5w-apple-framework-CoreData-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/qyp3nayr2rpfz4v4x3yar5pg5ggr5g04-apple-private-framework-UIFoundation-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/qyp3nayr2rpfz4v4x3yar5pg5ggr5g04-apple-private-framework-UIFoundation-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/qyp3nayr2rpfz4v4x3yar5pg5ggr5g04-apple-private-framework-UIFoundation-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/qyp3nayr2rpfz4v4x3yar5pg5ggr5g04-apple-private-framework-UIFoundation-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/qyp3nayr2rpfz4v4x3yar5pg5ggr5g04-apple-private-framework-UIFoundation-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/cdnk38zx9qb355cw3zymxk8kxwjrgbhm-apple-framework-Cocoa-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/cdnk38zx9qb355cw3zymxk8kxwjrgbhm-apple-framework-Cocoa-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/cdnk38zx9qb355cw3zymxk8kxwjrgbhm-apple-framework-Cocoa-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/cdnk38zx9qb355cw3zymxk8kxwjrgbhm-apple-framework-Cocoa-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/cdnk38zx9qb355cw3zymxk8kxwjrgbhm-apple-framework-Cocoa-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/b3dgxjav1pf1g1q90vq374pfcg32f1h6-apple-framework-LDAP-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/b3dgxjav1pf1g1q90vq374pfcg32f1h6-apple-framework-LDAP-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/b3dgxjav1pf1g1q90vq374pfcg32f1h6-apple-framework-LDAP-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/b3dgxjav1pf1g1q90vq374pfcg32f1h6-apple-framework-LDAP-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/b3dgxjav1pf1g1q90vq374pfcg32f1h6-apple-framework-LDAP-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/q2zfirdvkgk7xm8nlbg2rxj2bjyxqcvk-apple-framework-OpenAL-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/q2zfirdvkgk7xm8nlbg2rxj2bjyxqcvk-apple-framework-OpenAL-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/q2zfirdvkgk7xm8nlbg2rxj2bjyxqcvk-apple-framework-OpenAL-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/q2zfirdvkgk7xm8nlbg2rxj2bjyxqcvk-apple-framework-OpenAL-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/q2zfirdvkgk7xm8nlbg2rxj2bjyxqcvk-apple-framework-OpenAL-11.0.0
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/bm05szbb0azizd8v1xcyf7gs3lnyscrn-openldap-2.6.7-dev
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/bm05szbb0azizd8v1xcyf7gs3lnyscrn-openldap-2.6.7-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/bm05szbb0azizd8v1xcyf7gs3lnyscrn-openldap-2.6.7-dev
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/bm05szbb0azizd8v1xcyf7gs3lnyscrn-openldap-2.6.7-dev
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/bm05szbb0azizd8v1xcyf7gs3lnyscrn-openldap-2.6.7-dev
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/rzbnnb86x9jpwixq9jnnc05cw2pa3k2f-openldap-2.6.7
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/rzbnnb86x9jpwixq9jnnc05cw2pa3k2f-openldap-2.6.7
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/rzbnnb86x9jpwixq9jnnc05cw2pa3k2f-openldap-2.6.7
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/rzbnnb86x9jpwixq9jnnc05cw2pa3k2f-openldap-2.6.7
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/rzbnnb86x9jpwixq9jnnc05cw2pa3k2f-openldap-2.6.7
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4
calling 'envHostTargetHook' function hook 'pkgConfigWrapper_addPkgConfigPath' /nix/store/zdbn5dc2rrmw37jzj09xa0p932q6v28g-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'sdkRootHook' /nix/store/zdbn5dc2rrmw37jzj09xa0p932q6v28g-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/zdbn5dc2rrmw37jzj09xa0p932q6v28g-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/zdbn5dc2rrmw37jzj09xa0p932q6v28g-apple-framework-CoreFoundation-11.0.0
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/zdbn5dc2rrmw37jzj09xa0p932q6v28g-apple-framework-CoreFoundation-11.0.0
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/zj51kvqba5a1ngdqawifjk1lbbgnksaz-source
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/zj51kvqba5a1ngdqawifjk1lbbgnksaz-source
source root is source
calling 'postUnpack' function hook '_ensureNewerSources'
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/unittests/windowstests.py
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/nq8xp1vhi4k21wy0b54fdhgqwxh2cdpb-001-fix-rpath.patch
patching file mesonbuild/backend/backends.py
Hunk #1 succeeded at 726 (offset 3 lines).
applying patch /nix/store/xn7sbm29b0ri3ky8sl3ilc43ad989m5v-002-clear-old-rpath.patch
patching file mesonbuild/scripts/depfixer.py
Hunk #1 succeeded at 349 (offset 13 lines).
applying patch /nix/store/clw5a2da9maifwc0lxq7i6hyl59kjpw0-003-more-env-vars.patch
patching file mesonbuild/environment.py
Hunk #1 succeeded at 60 (offset -8 lines).
applying patch /nix/store/5y9npfmzh5p28jlbgjsabkh3mn97vlsc-004-gir-fallback-path.patch
patching file mesonbuild/modules/gnome.py
Hunk #1 succeeded at 1209 with fuzz 1 (offset 286 lines).
applying patch /nix/store/71vi2f2zqx45wjrfj9q23fi32a72zk0f-005-boost-Do-not-add-system-paths-on-nix.patch
patching file mesonbuild/dependencies/boost.py
Hunk #1 succeeded at 698 (offset 11 lines).
applying patch /nix/store/rqk5h1ykl8d48dljk305sr027vhr8ps5-006-disable-bitcode.patch
patching file mesonbuild/compilers/mixins/clang.py
Hunk #1 succeeded at 54 (offset -2 lines).
patching file mesonbuild/linkers/linkers.py
Hunk #1 succeeded at 796 (offset 11 lines).
applying patch /nix/store/7fp6yw6r8a3sf07h26fm84y4vcf5p8lr-007-freebsd-pkgconfig-path.patch
patching file mesonbuild/modules/pkgconfig.py
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
calling 'preConfigure' function hook '_multioutConfig'
calling 'preConfigure' function hook 'forceLinkCoreFoundationFramework'
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/mesonbuild
copying mesonbuild/build.py -> build/lib/mesonbuild
copying mesonbuild/mcompile.py -> build/lib/mesonbuild
copying mesonbuild/options.py -> build/lib/mesonbuild
copying mesonbuild/minit.py -> build/lib/mesonbuild
copying mesonbuild/coredata.py -> build/lib/mesonbuild
copying mesonbuild/mdist.py -> build/lib/mesonbuild
copying mesonbuild/mdevenv.py -> build/lib/mesonbuild
copying mesonbuild/_typing.py -> build/lib/mesonbuild
copying mesonbuild/rewriter.py -> build/lib/mesonbuild
copying mesonbuild/mesonlib.py -> build/lib/mesonbuild
copying mesonbuild/optinterpreter.py -> build/lib/mesonbuild
copying mesonbuild/__init__.py -> build/lib/mesonbuild
copying mesonbuild/minstall.py -> build/lib/mesonbuild
copying mesonbuild/mparser.py -> build/lib/mesonbuild
copying mesonbuild/mlog.py -> build/lib/mesonbuild
copying mesonbuild/arglist.py -> build/lib/mesonbuild
copying mesonbuild/programs.py -> build/lib/mesonbuild
copying mesonbuild/mformat.py -> build/lib/mesonbuild
copying mesonbuild/msubprojects.py -> build/lib/mesonbuild
copying mesonbuild/mconf.py -> build/lib/mesonbuild
copying mesonbuild/msetup.py -> build/lib/mesonbuild
copying mesonbuild/mesonmain.py -> build/lib/mesonbuild
copying mesonbuild/envconfig.py -> build/lib/mesonbuild
copying mesonbuild/environment.py -> build/lib/mesonbuild
copying mesonbuild/mesondata.py -> build/lib/mesonbuild
copying mesonbuild/mtest.py -> build/lib/mesonbuild
copying mesonbuild/machinefile.py -> build/lib/mesonbuild
copying mesonbuild/_pathlib.py -> build/lib/mesonbuild
copying mesonbuild/munstable_coredata.py -> build/lib/mesonbuild
copying mesonbuild/depfile.py -> build/lib/mesonbuild
copying mesonbuild/mintro.py -> build/lib/mesonbuild
creating build/lib/mesonbuild/interpreter
copying mesonbuild/interpreter/compiler.py -> build/lib/mesonbuild/interpreter
copying mesonbuild/interpreter/interpreterobjects.py -> build/lib/mesonbuild/interpreter
copying mesonbuild/interpreter/type_checking.py -> build/lib/mesonbuild/interpreter
copying mesonbuild/interpreter/__init__.py -> build/lib/mesonbuild/interpreter
copying mesonbuild/interpreter/interpreter.py -> build/lib/mesonbuild/interpreter
copying mesonbuild/interpreter/mesonmain.py -> build/lib/mesonbuild/interpreter
copying mesonbuild/interpreter/dependencyfallbacks.py -> build/lib/mesonbuild/interpreter
copying mesonbuild/interpreter/kwargs.py -> build/lib/mesonbuild/interpreter
creating build/lib/mesonbuild/linkers
copying mesonbuild/linkers/__init__.py -> build/lib/mesonbuild/linkers
copying mesonbuild/linkers/detect.py -> build/lib/mesonbuild/linkers
copying mesonbuild/linkers/linkers.py -> build/lib/mesonbuild/linkers
copying mesonbuild/linkers/base.py -> build/lib/mesonbuild/linkers
creating build/lib/mesonbuild/cmake
copying mesonbuild/cmake/traceparser.py -> build/lib/mesonbuild/cmake
copying mesonbuild/cmake/__init__.py -> build/lib/mesonbuild/cmake
copying mesonbuild/cmake/fileapi.py -> build/lib/mesonbuild/cmake
copying mesonbuild/cmake/generator.py -> build/lib/mesonbuild/cmake
copying mesonbuild/cmake/interpreter.py -> build/lib/mesonbuild/cmake
copying mesonbuild/cmake/common.py -> build/lib/mesonbuild/cmake
copying mesonbuild/cmake/toolchain.py -> build/lib/mesonbuild/cmake
copying mesonbuild/cmake/tracetargets.py -> build/lib/mesonbuild/cmake
copying mesonbuild/cmake/executor.py -> build/lib/mesonbuild/cmake
creating build/lib/mesonbuild/interpreterbase
copying mesonbuild/interpreterbase/_unholder.py -> build/lib/mesonbuild/interpreterbase
copying mesonbuild/interpreterbase/disabler.py -> build/lib/mesonbuild/interpreterbase
copying mesonbuild/interpreterbase/baseobjects.py -> build/lib/mesonbuild/interpreterbase
copying mesonbuild/interpreterbase/operator.py -> build/lib/mesonbuild/interpreterbase
copying mesonbuild/interpreterbase/__init__.py -> build/lib/mesonbuild/interpreterbase
copying mesonbuild/interpreterbase/exceptions.py -> build/lib/mesonbuild/interpreterbase
copying mesonbuild/interpreterbase/helpers.py -> build/lib/mesonbuild/interpreterbase
copying mesonbuild/interpreterbase/interpreterbase.py -> build/lib/mesonbuild/interpreterbase
copying mesonbuild/interpreterbase/decorators.py -> build/lib/mesonbuild/interpreterbase
creating build/lib/mesonbuild/cargo
copying mesonbuild/cargo/cfg.py -> build/lib/mesonbuild/cargo
copying mesonbuild/cargo/version.py -> build/lib/mesonbuild/cargo
copying mesonbuild/cargo/manifest.py -> build/lib/mesonbuild/cargo
copying mesonbuild/cargo/__init__.py -> build/lib/mesonbuild/cargo
copying mesonbuild/cargo/builder.py -> build/lib/mesonbuild/cargo
copying mesonbuild/cargo/interpreter.py -> build/lib/mesonbuild/cargo
creating build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/misc.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/configtool.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/coarrays.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/cmake.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/ui.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/boost.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/qt.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/framework.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/__init__.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/dub.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/hdf5.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/factory.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/pkgconfig.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/platform.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/mpi.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/cuda.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/python.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/dev.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/scalapack.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/detect.py -> build/lib/mesonbuild/dependencies
copying mesonbuild/dependencies/base.py -> build/lib/mesonbuild/dependencies
creating build/lib/mesonbuild/utils
copying mesonbuild/utils/__init__.py -> build/lib/mesonbuild/utils
copying mesonbuild/utils/core.py -> build/lib/mesonbuild/utils
copying mesonbuild/utils/vsenv.py -> build/lib/mesonbuild/utils
copying mesonbuild/utils/win32.py -> build/lib/mesonbuild/utils
copying mesonbuild/utils/platform.py -> build/lib/mesonbuild/utils
copying mesonbuild/utils/posix.py -> build/lib/mesonbuild/utils
copying mesonbuild/utils/universal.py -> build/lib/mesonbuild/utils
creating build/lib/mesonbuild/backend
copying mesonbuild/backend/vs2013backend.py -> build/lib/mesonbuild/backend
copying mesonbuild/backend/vs2015backend.py -> build/lib/mesonbuild/backend
copying mesonbuild/backend/xcodebackend.py -> build/lib/mesonbuild/backend
copying mesonbuild/backend/vs2012backend.py -> build/lib/mesonbuild/backend
copying mesonbuild/backend/__init__.py -> build/lib/mesonbuild/backend
copying mesonbuild/backend/vs2019backend.py -> build/lib/mesonbuild/backend
copying mesonbuild/backend/nonebackend.py -> build/lib/mesonbuild/backend
copying mesonbuild/backend/backends.py -> build/lib/mesonbuild/backend
copying mesonbuild/backend/vs2017backend.py -> build/lib/mesonbuild/backend
copying mesonbuild/backend/vs2022backend.py -> build/lib/mesonbuild/backend
copying mesonbuild/backend/vs2010backend.py -> build/lib/mesonbuild/backend
copying mesonbuild/backend/ninjabackend.py -> build/lib/mesonbuild/backend
creating build/lib/mesonbuild/wrap
copying mesonbuild/wrap/__init__.py -> build/lib/mesonbuild/wrap
copying mesonbuild/wrap/wraptool.py -> build/lib/mesonbuild/wrap
copying mesonbuild/wrap/wrap.py -> build/lib/mesonbuild/wrap
creating build/lib/mesonbuild/scripts
copying mesonbuild/scripts/tags.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/run_tool.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/regen_checker.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/cmake_run_ctgt.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/python_info.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/gettext.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/externalproject.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/clangformat.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/symbolextractor.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/clangtidy.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/__init__.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/copy.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/env2mfile.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/coverage.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/scanbuild.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/pycompile.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/test_loaded_modules.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/yasm.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/depfixer.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/cleantrees.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/hotdochelper.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/uninstall.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/itstool.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/dirchanger.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/vcstagger.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/meson_exe.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/msgfmthelper.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/gtkdochelper.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/delwithsuffix.py -> build/lib/mesonbuild/scripts
copying mesonbuild/scripts/depscan.py -> build/lib/mesonbuild/scripts
creating build/lib/mesonbuild/ast
copying mesonbuild/ast/postprocess.py -> build/lib/mesonbuild/ast
copying mesonbuild/ast/__init__.py -> build/lib/mesonbuild/ast
copying mesonbuild/ast/interpreter.py -> build/lib/mesonbuild/ast
copying mesonbuild/ast/visitor.py -> build/lib/mesonbuild/ast
copying mesonbuild/ast/introspection.py -> build/lib/mesonbuild/ast
copying mesonbuild/ast/printer.py -> build/lib/mesonbuild/ast
creating build/lib/mesonbuild/templates
copying mesonbuild/templates/ctemplates.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/mesontemplates.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/rusttemplates.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/sampleimpl.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/cstemplates.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/fortrantemplates.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/cudatemplates.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/__init__.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/dlangtemplates.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/samplefactory.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/objcpptemplates.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/objctemplates.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/cpptemplates.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/valatemplates.py -> build/lib/mesonbuild/templates
copying mesonbuild/templates/javatemplates.py -> build/lib/mesonbuild/templates
creating build/lib/mesonbuild/compilers
copying mesonbuild/compilers/java.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/cython.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/objcpp.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/__init__.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/d.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/cpp.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/vala.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/asm.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/cs.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/c.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/cuda.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/objc.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/swift.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/compilers.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/c_function_attributes.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/fortran.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/detect.py -> build/lib/mesonbuild/compilers
copying mesonbuild/compilers/rust.py -> build/lib/mesonbuild/compilers
creating build/lib/mesonbuild/modules
copying mesonbuild/modules/java.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/python3.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/_qt.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/dlang.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/cmake.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/simd.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/qt4.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/qt5.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/__init__.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/pkgconfig.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/icestorm.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/qt6.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/cuda.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/gnome.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/fs.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/python.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/sourceset.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/keyval.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/i18n.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/windows.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/wayland.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/modtest.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/external_project.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/hotdoc.py -> build/lib/mesonbuild/modules
copying mesonbuild/modules/rust.py -> build/lib/mesonbuild/modules
creating build/lib/mesonbuild/interpreter/primitives
copying mesonbuild/interpreter/primitives/range.py -> build/lib/mesonbuild/interpreter/primitives
copying mesonbuild/interpreter/primitives/__init__.py -> build/lib/mesonbuild/interpreter/primitives
copying mesonbuild/interpreter/primitives/boolean.py -> build/lib/mesonbuild/interpreter/primitives
copying mesonbuild/interpreter/primitives/integer.py -> build/lib/mesonbuild/interpreter/primitives
copying mesonbuild/interpreter/primitives/dict.py -> build/lib/mesonbuild/interpreter/primitives
copying mesonbuild/interpreter/primitives/string.py -> build/lib/mesonbuild/interpreter/primitives
copying mesonbuild/interpreter/primitives/array.py -> build/lib/mesonbuild/interpreter/primitives
creating build/lib/mesonbuild/cmake/data
copying mesonbuild/cmake/data/__init__.py -> build/lib/mesonbuild/cmake/data
creating build/lib/mesonbuild/dependencies/data
copying mesonbuild/dependencies/data/__init__.py -> build/lib/mesonbuild/dependencies/data
creating build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/gnu.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/intel.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/pgi.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/visualstudio.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/ti.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/metrowerks.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/ccrx.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/emscripten.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/islinker.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/__init__.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/xc16.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/compcert.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/arm.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/clike.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/elbrus.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/apple.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/compilers/mixins/clang.py -> build/lib/mesonbuild/compilers/mixins
copying mesonbuild/scripts/cmd_or_ps.ps1 -> build/lib/mesonbuild/scripts
copying mesonbuild/cmake/data/preload.cmake -> build/lib/mesonbuild/cmake/data
copying mesonbuild/dependencies/data/CMakePathInfo.txt -> build/lib/mesonbuild/dependencies/data
copying mesonbuild/dependencies/data/CMakeLists.txt -> build/lib/mesonbuild/dependencies/data
copying mesonbuild/dependencies/data/CMakeListsLLVM.txt -> build/lib/mesonbuild/dependencies/data
/nix/store/1pslb7lqp6l2dac607jb82pjm6hzcgy3-python3.12-setuptools-70.0.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py:66: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
installing to build/bdist.macosx-11.0-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-11.0-arm64
creating build/bdist.macosx-11.0-arm64/wheel
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter
copying build/lib/mesonbuild/interpreter/compiler.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter
copying build/lib/mesonbuild/interpreter/interpreterobjects.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter
copying build/lib/mesonbuild/interpreter/type_checking.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter
copying build/lib/mesonbuild/interpreter/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter/primitives
copying build/lib/mesonbuild/interpreter/primitives/range.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter/primitives
copying build/lib/mesonbuild/interpreter/primitives/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter/primitives
copying build/lib/mesonbuild/interpreter/primitives/boolean.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter/primitives
copying build/lib/mesonbuild/interpreter/primitives/integer.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter/primitives
copying build/lib/mesonbuild/interpreter/primitives/dict.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter/primitives
copying build/lib/mesonbuild/interpreter/primitives/string.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter/primitives
copying build/lib/mesonbuild/interpreter/primitives/array.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter/primitives
copying build/lib/mesonbuild/interpreter/interpreter.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter
copying build/lib/mesonbuild/interpreter/mesonmain.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter
copying build/lib/mesonbuild/interpreter/dependencyfallbacks.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter
copying build/lib/mesonbuild/interpreter/kwargs.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreter
copying build/lib/mesonbuild/build.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/mcompile.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/options.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/minit.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/coredata.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/mdist.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/mdevenv.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/_typing.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/linkers
copying build/lib/mesonbuild/linkers/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/linkers
copying build/lib/mesonbuild/linkers/detect.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/linkers
copying build/lib/mesonbuild/linkers/linkers.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/linkers
copying build/lib/mesonbuild/linkers/base.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/linkers
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cmake
copying build/lib/mesonbuild/cmake/traceparser.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cmake
copying build/lib/mesonbuild/cmake/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cmake
copying build/lib/mesonbuild/cmake/fileapi.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cmake
copying build/lib/mesonbuild/cmake/generator.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cmake
copying build/lib/mesonbuild/cmake/interpreter.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cmake
copying build/lib/mesonbuild/cmake/common.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cmake
copying build/lib/mesonbuild/cmake/toolchain.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cmake
copying build/lib/mesonbuild/cmake/tracetargets.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cmake
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cmake/data
copying build/lib/mesonbuild/cmake/data/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cmake/data
copying build/lib/mesonbuild/cmake/data/preload.cmake -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cmake/data
copying build/lib/mesonbuild/cmake/executor.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cmake
copying build/lib/mesonbuild/rewriter.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreterbase
copying build/lib/mesonbuild/interpreterbase/_unholder.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreterbase
copying build/lib/mesonbuild/interpreterbase/disabler.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreterbase
copying build/lib/mesonbuild/interpreterbase/baseobjects.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreterbase
copying build/lib/mesonbuild/interpreterbase/operator.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreterbase
copying build/lib/mesonbuild/interpreterbase/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreterbase
copying build/lib/mesonbuild/interpreterbase/exceptions.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreterbase
copying build/lib/mesonbuild/interpreterbase/helpers.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreterbase
copying build/lib/mesonbuild/interpreterbase/interpreterbase.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreterbase
copying build/lib/mesonbuild/interpreterbase/decorators.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/interpreterbase
copying build/lib/mesonbuild/mesonlib.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cargo
copying build/lib/mesonbuild/cargo/cfg.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cargo
copying build/lib/mesonbuild/cargo/version.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cargo
copying build/lib/mesonbuild/cargo/manifest.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cargo
copying build/lib/mesonbuild/cargo/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cargo
copying build/lib/mesonbuild/cargo/builder.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cargo
copying build/lib/mesonbuild/cargo/interpreter.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/cargo
copying build/lib/mesonbuild/optinterpreter.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/misc.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/configtool.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/coarrays.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/cmake.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/ui.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/boost.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/qt.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/framework.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/dub.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/hdf5.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/factory.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/pkgconfig.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/platform.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/mpi.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/cuda.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/python.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/dev.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/scalapack.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies/data
copying build/lib/mesonbuild/dependencies/data/CMakePathInfo.txt -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies/data
copying build/lib/mesonbuild/dependencies/data/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies/data
copying build/lib/mesonbuild/dependencies/data/CMakeLists.txt -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies/data
copying build/lib/mesonbuild/dependencies/data/CMakeListsLLVM.txt -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies/data
copying build/lib/mesonbuild/dependencies/detect.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/dependencies/base.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/dependencies
copying build/lib/mesonbuild/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/minstall.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/utils
copying build/lib/mesonbuild/utils/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/utils
copying build/lib/mesonbuild/utils/core.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/utils
copying build/lib/mesonbuild/utils/vsenv.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/utils
copying build/lib/mesonbuild/utils/win32.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/utils
copying build/lib/mesonbuild/utils/platform.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/utils
copying build/lib/mesonbuild/utils/posix.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/utils
copying build/lib/mesonbuild/utils/universal.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/utils
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/backend
copying build/lib/mesonbuild/backend/vs2013backend.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/backend
copying build/lib/mesonbuild/backend/vs2015backend.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/backend
copying build/lib/mesonbuild/backend/xcodebackend.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/backend
copying build/lib/mesonbuild/backend/vs2012backend.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/backend
copying build/lib/mesonbuild/backend/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/backend
copying build/lib/mesonbuild/backend/vs2019backend.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/backend
copying build/lib/mesonbuild/backend/nonebackend.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/backend
copying build/lib/mesonbuild/backend/backends.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/backend
copying build/lib/mesonbuild/backend/vs2017backend.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/backend
copying build/lib/mesonbuild/backend/vs2022backend.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/backend
copying build/lib/mesonbuild/backend/vs2010backend.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/backend
copying build/lib/mesonbuild/backend/ninjabackend.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/backend
copying build/lib/mesonbuild/mparser.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/mlog.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/arglist.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/wrap
copying build/lib/mesonbuild/wrap/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/wrap
copying build/lib/mesonbuild/wrap/wraptool.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/wrap
copying build/lib/mesonbuild/wrap/wrap.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/wrap
copying build/lib/mesonbuild/programs.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/mformat.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/msubprojects.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/mconf.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/msetup.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/mesonmain.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/envconfig.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/tags.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/run_tool.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/regen_checker.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/cmake_run_ctgt.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/python_info.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/gettext.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/externalproject.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/cmd_or_ps.ps1 -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/clangformat.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/symbolextractor.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/clangtidy.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/copy.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/env2mfile.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/coverage.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/scanbuild.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/pycompile.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/test_loaded_modules.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/yasm.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/depfixer.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/cleantrees.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/hotdochelper.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/uninstall.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/itstool.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/dirchanger.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/vcstagger.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/meson_exe.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/msgfmthelper.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/gtkdochelper.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/delwithsuffix.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/scripts/depscan.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/scripts
copying build/lib/mesonbuild/environment.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/ast
copying build/lib/mesonbuild/ast/postprocess.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/ast
copying build/lib/mesonbuild/ast/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/ast
copying build/lib/mesonbuild/ast/interpreter.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/ast
copying build/lib/mesonbuild/ast/visitor.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/ast
copying build/lib/mesonbuild/ast/introspection.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/ast
copying build/lib/mesonbuild/ast/printer.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/ast
copying build/lib/mesonbuild/mesondata.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/ctemplates.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/mesontemplates.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/rusttemplates.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/sampleimpl.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/cstemplates.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/fortrantemplates.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/cudatemplates.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/dlangtemplates.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/samplefactory.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/objcpptemplates.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/objctemplates.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/cpptemplates.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/valatemplates.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/templates/javatemplates.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/templates
copying build/lib/mesonbuild/mtest.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/machinefile.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/_pathlib.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/munstable_coredata.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
copying build/lib/mesonbuild/depfile.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/java.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/cython.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/gnu.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/intel.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/pgi.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/visualstudio.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/ti.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/metrowerks.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/ccrx.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/emscripten.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/islinker.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/xc16.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/compcert.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/arm.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/clike.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/elbrus.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/apple.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/mixins/clang.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers/mixins
copying build/lib/mesonbuild/compilers/objcpp.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/d.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/cpp.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/vala.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/asm.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/cs.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/c.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/cuda.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/objc.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/swift.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/compilers.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/c_function_attributes.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/fortran.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/detect.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
copying build/lib/mesonbuild/compilers/rust.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/compilers
creating build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/java.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/python3.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/_qt.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/dlang.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/cmake.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/simd.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/qt4.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/qt5.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/pkgconfig.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/icestorm.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/qt6.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/cuda.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/gnome.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/fs.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/python.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/sourceset.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/keyval.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/i18n.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/windows.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/wayland.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/modtest.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/external_project.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/hotdoc.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/modules/rust.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild/modules
copying build/lib/mesonbuild/mintro.py -> build/bdist.macosx-11.0-arm64/wheel/mesonbuild
running install_data
creating build/bdist.macosx-11.0-arm64/wheel/meson-1.5.0.data
creating build/bdist.macosx-11.0-arm64/wheel/meson-1.5.0.data/data
creating build/bdist.macosx-11.0-arm64/wheel/meson-1.5.0.data/data/share
creating build/bdist.macosx-11.0-arm64/wheel/meson-1.5.0.data/data/share/man
creating build/bdist.macosx-11.0-arm64/wheel/meson-1.5.0.data/data/share/man/man1
copying man/meson.1 -> build/bdist.macosx-11.0-arm64/wheel/meson-1.5.0.data/data/share/man/man1
creating build/bdist.macosx-11.0-arm64/wheel/meson-1.5.0.data/data/share/polkit-1
creating build/bdist.macosx-11.0-arm64/wheel/meson-1.5.0.data/data/share/polkit-1/actions
copying data/com.mesonbuild.install.policy -> build/bdist.macosx-11.0-arm64/wheel/meson-1.5.0.data/data/share/polkit-1/actions
running install_egg_info
running egg_info
creating meson.egg-info
writing meson.egg-info/PKG-INFO
writing dependency_links to meson.egg-info/dependency_links.txt
writing entry points to meson.egg-info/entry_points.txt
writing requirements to meson.egg-info/requires.txt
writing top-level names to meson.egg-info/top_level.txt
writing manifest file 'meson.egg-info/SOURCES.txt'
reading manifest file 'meson.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'COPYING'
writing manifest file 'meson.egg-info/SOURCES.txt'
Copying meson.egg-info to build/bdist.macosx-11.0-arm64/wheel/meson-1.5.0-py3.12.egg-info
running install_scripts
creating build/bdist.macosx-11.0-arm64/wheel/meson-1.5.0.dist-info/WHEEL
creating 'dist/meson-1.5.0-py3-none-any.whl' and adding 'build/bdist.macosx-11.0-arm64/wheel' to it
adding 'meson-1.5.0.data/data/share/man/man1/meson.1'
adding 'meson-1.5.0.data/data/share/polkit-1/actions/com.mesonbuild.install.policy'
adding 'mesonbuild/__init__.py'
adding 'mesonbuild/_pathlib.py'
adding 'mesonbuild/_typing.py'
adding 'mesonbuild/arglist.py'
adding 'mesonbuild/build.py'
adding 'mesonbuild/coredata.py'
adding 'mesonbuild/depfile.py'
adding 'mesonbuild/envconfig.py'
adding 'mesonbuild/environment.py'
adding 'mesonbuild/machinefile.py'
adding 'mesonbuild/mcompile.py'
adding 'mesonbuild/mconf.py'
adding 'mesonbuild/mdevenv.py'
adding 'mesonbuild/mdist.py'
adding 'mesonbuild/mesondata.py'
adding 'mesonbuild/mesonlib.py'
adding 'mesonbuild/mesonmain.py'
adding 'mesonbuild/mformat.py'
adding 'mesonbuild/minit.py'
adding 'mesonbuild/minstall.py'
adding 'mesonbuild/mintro.py'
adding 'mesonbuild/mlog.py'
adding 'mesonbuild/mparser.py'
adding 'mesonbuild/msetup.py'
adding 'mesonbuild/msubprojects.py'
adding 'mesonbuild/mtest.py'
adding 'mesonbuild/munstable_coredata.py'
adding 'mesonbuild/optinterpreter.py'
adding 'mesonbuild/options.py'
adding 'mesonbuild/programs.py'
adding 'mesonbuild/rewriter.py'
adding 'mesonbuild/ast/__init__.py'
adding 'mesonbuild/ast/interpreter.py'
adding 'mesonbuild/ast/introspection.py'
adding 'mesonbuild/ast/postprocess.py'
adding 'mesonbuild/ast/printer.py'
adding 'mesonbuild/ast/visitor.py'
adding 'mesonbuild/backend/__init__.py'
adding 'mesonbuild/backend/backends.py'
adding 'mesonbuild/backend/ninjabackend.py'
adding 'mesonbuild/backend/nonebackend.py'
adding 'mesonbuild/backend/vs2010backend.py'
adding 'mesonbuild/backend/vs2012backend.py'
adding 'mesonbuild/backend/vs2013backend.py'
adding 'mesonbuild/backend/vs2015backend.py'
adding 'mesonbuild/backend/vs2017backend.py'
adding 'mesonbuild/backend/vs2019backend.py'
adding 'mesonbuild/backend/vs2022backend.py'
adding 'mesonbuild/backend/xcodebackend.py'
adding 'mesonbuild/cargo/__init__.py'
adding 'mesonbuild/cargo/builder.py'
adding 'mesonbuild/cargo/cfg.py'
adding 'mesonbuild/cargo/interpreter.py'
adding 'mesonbuild/cargo/manifest.py'
adding 'mesonbuild/cargo/version.py'
adding 'mesonbuild/cmake/__init__.py'
adding 'mesonbuild/cmake/common.py'
adding 'mesonbuild/cmake/executor.py'
adding 'mesonbuild/cmake/fileapi.py'
adding 'mesonbuild/cmake/generator.py'
adding 'mesonbuild/cmake/interpreter.py'
adding 'mesonbuild/cmake/toolchain.py'
adding 'mesonbuild/cmake/traceparser.py'
adding 'mesonbuild/cmake/tracetargets.py'
adding 'mesonbuild/cmake/data/__init__.py'
adding 'mesonbuild/cmake/data/preload.cmake'
adding 'mesonbuild/compilers/__init__.py'
adding 'mesonbuild/compilers/asm.py'
adding 'mesonbuild/compilers/c.py'
adding 'mesonbuild/compilers/c_function_attributes.py'
adding 'mesonbuild/compilers/compilers.py'
adding 'mesonbuild/compilers/cpp.py'
adding 'mesonbuild/compilers/cs.py'
adding 'mesonbuild/compilers/cuda.py'
adding 'mesonbuild/compilers/cython.py'
adding 'mesonbuild/compilers/d.py'
adding 'mesonbuild/compilers/detect.py'
adding 'mesonbuild/compilers/fortran.py'
adding 'mesonbuild/compilers/java.py'
adding 'mesonbuild/compilers/objc.py'
adding 'mesonbuild/compilers/objcpp.py'
adding 'mesonbuild/compilers/rust.py'
adding 'mesonbuild/compilers/swift.py'
adding 'mesonbuild/compilers/vala.py'
adding 'mesonbuild/compilers/mixins/__init__.py'
adding 'mesonbuild/compilers/mixins/apple.py'
adding 'mesonbuild/compilers/mixins/arm.py'
adding 'mesonbuild/compilers/mixins/ccrx.py'
adding 'mesonbuild/compilers/mixins/clang.py'
adding 'mesonbuild/compilers/mixins/clike.py'
adding 'mesonbuild/compilers/mixins/compcert.py'
adding 'mesonbuild/compilers/mixins/elbrus.py'
adding 'mesonbuild/compilers/mixins/emscripten.py'
adding 'mesonbuild/compilers/mixins/gnu.py'
adding 'mesonbuild/compilers/mixins/intel.py'
adding 'mesonbuild/compilers/mixins/islinker.py'
adding 'mesonbuild/compilers/mixins/metrowerks.py'
adding 'mesonbuild/compilers/mixins/pgi.py'
adding 'mesonbuild/compilers/mixins/ti.py'
adding 'mesonbuild/compilers/mixins/visualstudio.py'
adding 'mesonbuild/compilers/mixins/xc16.py'
adding 'mesonbuild/dependencies/__init__.py'
adding 'mesonbuild/dependencies/base.py'
adding 'mesonbuild/dependencies/boost.py'
adding 'mesonbuild/dependencies/cmake.py'
adding 'mesonbuild/dependencies/coarrays.py'
adding 'mesonbuild/dependencies/configtool.py'
adding 'mesonbuild/dependencies/cuda.py'
adding 'mesonbuild/dependencies/detect.py'
adding 'mesonbuild/dependencies/dev.py'
adding 'mesonbuild/dependencies/dub.py'
adding 'mesonbuild/dependencies/factory.py'
adding 'mesonbuild/dependencies/framework.py'
adding 'mesonbuild/dependencies/hdf5.py'
adding 'mesonbuild/dependencies/misc.py'
adding 'mesonbuild/dependencies/mpi.py'
adding 'mesonbuild/dependencies/pkgconfig.py'
adding 'mesonbuild/dependencies/platform.py'
adding 'mesonbuild/dependencies/python.py'
adding 'mesonbuild/dependencies/qt.py'
adding 'mesonbuild/dependencies/scalapack.py'
adding 'mesonbuild/dependencies/ui.py'
adding 'mesonbuild/dependencies/data/CMakeLists.txt'
adding 'mesonbuild/dependencies/data/CMakeListsLLVM.txt'
adding 'mesonbuild/dependencies/data/CMakePathInfo.txt'
adding 'mesonbuild/dependencies/data/__init__.py'
adding 'mesonbuild/interpreter/__init__.py'
adding 'mesonbuild/interpreter/compiler.py'
adding 'mesonbuild/interpreter/dependencyfallbacks.py'
adding 'mesonbuild/interpreter/interpreter.py'
adding 'mesonbuild/interpreter/interpreterobjects.py'
adding 'mesonbuild/interpreter/kwargs.py'
adding 'mesonbuild/interpreter/mesonmain.py'
adding 'mesonbuild/interpreter/type_checking.py'
adding 'mesonbuild/interpreter/primitives/__init__.py'
adding 'mesonbuild/interpreter/primitives/array.py'
adding 'mesonbuild/interpreter/primitives/boolean.py'
adding 'mesonbuild/interpreter/primitives/dict.py'
adding 'mesonbuild/interpreter/primitives/integer.py'
adding 'mesonbuild/interpreter/primitives/range.py'
adding 'mesonbuild/interpreter/primitives/string.py'
adding 'mesonbuild/interpreterbase/__init__.py'
adding 'mesonbuild/interpreterbase/_unholder.py'
adding 'mesonbuild/interpreterbase/baseobjects.py'
adding 'mesonbuild/interpreterbase/decorators.py'
adding 'mesonbuild/interpreterbase/disabler.py'
adding 'mesonbuild/interpreterbase/exceptions.py'
adding 'mesonbuild/interpreterbase/helpers.py'
adding 'mesonbuild/interpreterbase/interpreterbase.py'
adding 'mesonbuild/interpreterbase/operator.py'
adding 'mesonbuild/linkers/__init__.py'
adding 'mesonbuild/linkers/base.py'
adding 'mesonbuild/linkers/detect.py'
adding 'mesonbuild/linkers/linkers.py'
adding 'mesonbuild/modules/__init__.py'
adding 'mesonbuild/modules/_qt.py'
adding 'mesonbuild/modules/cmake.py'
adding 'mesonbuild/modules/cuda.py'
adding 'mesonbuild/modules/dlang.py'
adding 'mesonbuild/modules/external_project.py'
adding 'mesonbuild/modules/fs.py'
adding 'mesonbuild/modules/gnome.py'
adding 'mesonbuild/modules/hotdoc.py'
adding 'mesonbuild/modules/i18n.py'
adding 'mesonbuild/modules/icestorm.py'
adding 'mesonbuild/modules/java.py'
adding 'mesonbuild/modules/keyval.py'
adding 'mesonbuild/modules/modtest.py'
adding 'mesonbuild/modules/pkgconfig.py'
adding 'mesonbuild/modules/python.py'
adding 'mesonbuild/modules/python3.py'
adding 'mesonbuild/modules/qt4.py'
adding 'mesonbuild/modules/qt5.py'
adding 'mesonbuild/modules/qt6.py'
adding 'mesonbuild/modules/rust.py'
adding 'mesonbuild/modules/simd.py'
adding 'mesonbuild/modules/sourceset.py'
adding 'mesonbuild/modules/wayland.py'
adding 'mesonbuild/modules/windows.py'
adding 'mesonbuild/scripts/__init__.py'
adding 'mesonbuild/scripts/clangformat.py'
adding 'mesonbuild/scripts/clangtidy.py'
adding 'mesonbuild/scripts/cleantrees.py'
adding 'mesonbuild/scripts/cmake_run_ctgt.py'
adding 'mesonbuild/scripts/cmd_or_ps.ps1'
adding 'mesonbuild/scripts/copy.py'
adding 'mesonbuild/scripts/coverage.py'
adding 'mesonbuild/scripts/delwithsuffix.py'
adding 'mesonbuild/scripts/depfixer.py'
adding 'mesonbuild/scripts/depscan.py'
adding 'mesonbuild/scripts/dirchanger.py'
adding 'mesonbuild/scripts/env2mfile.py'
adding 'mesonbuild/scripts/externalproject.py'
adding 'mesonbuild/scripts/gettext.py'
adding 'mesonbuild/scripts/gtkdochelper.py'
adding 'mesonbuild/scripts/hotdochelper.py'
adding 'mesonbuild/scripts/itstool.py'
adding 'mesonbuild/scripts/meson_exe.py'
adding 'mesonbuild/scripts/msgfmthelper.py'
adding 'mesonbuild/scripts/pycompile.py'
adding 'mesonbuild/scripts/python_info.py'
adding 'mesonbuild/scripts/regen_checker.py'
adding 'mesonbuild/scripts/run_tool.py'
adding 'mesonbuild/scripts/scanbuild.py'
adding 'mesonbuild/scripts/symbolextractor.py'
adding 'mesonbuild/scripts/tags.py'
adding 'mesonbuild/scripts/test_loaded_modules.py'
adding 'mesonbuild/scripts/uninstall.py'
adding 'mesonbuild/scripts/vcstagger.py'
adding 'mesonbuild/scripts/yasm.py'
adding 'mesonbuild/templates/__init__.py'
adding 'mesonbuild/templates/cpptemplates.py'
adding 'mesonbuild/templates/cstemplates.py'
adding 'mesonbuild/templates/ctemplates.py'
adding 'mesonbuild/templates/cudatemplates.py'
adding 'mesonbuild/templates/dlangtemplates.py'
adding 'mesonbuild/templates/fortrantemplates.py'
adding 'mesonbuild/templates/javatemplates.py'
adding 'mesonbuild/templates/mesontemplates.py'
adding 'mesonbuild/templates/objcpptemplates.py'
adding 'mesonbuild/templates/objctemplates.py'
adding 'mesonbuild/templates/rusttemplates.py'
adding 'mesonbuild/templates/samplefactory.py'
adding 'mesonbuild/templates/sampleimpl.py'
adding 'mesonbuild/templates/valatemplates.py'
adding 'mesonbuild/utils/__init__.py'
adding 'mesonbuild/utils/core.py'
adding 'mesonbuild/utils/platform.py'
adding 'mesonbuild/utils/posix.py'
adding 'mesonbuild/utils/universal.py'
adding 'mesonbuild/utils/vsenv.py'
adding 'mesonbuild/utils/win32.py'
adding 'mesonbuild/wrap/__init__.py'
adding 'mesonbuild/wrap/wrap.py'
adding 'mesonbuild/wrap/wraptool.py'
adding 'meson-1.5.0.dist-info/COPYING'
adding 'meson-1.5.0.dist-info/METADATA'
adding 'meson-1.5.0.dist-info/WHEEL'
adding 'meson-1.5.0.dist-info/entry_points.txt'
adding 'meson-1.5.0.dist-info/top_level.txt'
adding 'meson-1.5.0.dist-info/RECORD'
removing build/bdist.macosx-11.0-arm64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed meson-1.5.0-py3-none-any.whl
evaling implicit 'postInstall' string hook
Finished executing pypaInstallPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
calling 'preFixup' function hook '_moveToShare'
calling 'preFixup' function hook '_multioutDocs'
calling 'preFixup' function hook '_multioutDevs'
evaling 'fixupOutput' string hook 'if [[ -z "${noAuditTmpdir-}" && -e "$prefix" ]]; then auditTmpdir "$prefix"; fi'
checking for references to /private/tmp/nix-build-meson-1.5.0.drv-1/ in /nix/store/h0246rcfmxpfp0ady4ha80cdz4nsc228-meson-1.5.0...
evaling 'fixupOutput' string hook 'if [ -z "${dontGzipMan-}" ]; then compressManPages "$prefix"; fi'
gzipping man pages under /nix/store/h0246rcfmxpfp0ady4ha80cdz4nsc228-meson-1.5.0/share/man/
calling 'fixupOutput' function hook '_moveLib64'
calling 'fixupOutput' function hook '_moveSbin'
calling 'fixupOutput' function hook '_moveSystemdUserUnits'
calling 'fixupOutput' function hook 'patchShebangsAuto'
patching script interpreter paths in /nix/store/h0246rcfmxpfp0ady4ha80cdz4nsc228-meson-1.5.0
calling 'fixupOutput' function hook '_pruneLibtoolFiles'
calling 'fixupOutput' function hook '_doStrip'
stripping (with command strip and flags -S) in  /nix/store/h0246rcfmxpfp0ady4ha80cdz4nsc228-meson-1.5.0/lib /nix/store/h0246rcfmxpfp0ady4ha80cdz4nsc228-meson-1.5.0/bin
evaling 'fixupOutput' string hook 'if [[ -z "${noAuditTmpdir-}" && -e "$prefix" ]]; then auditTmpdir "$prefix"; fi'
checking for references to /private/tmp/nix-build-meson-1.5.0.drv-1/ in /nix/store/34f1fmwz149z63rf20cbgkp1f0frmakw-meson-1.5.0-dist...
evaling 'fixupOutput' string hook 'if [ -z "${dontGzipMan-}" ]; then compressManPages "$prefix"; fi'
calling 'fixupOutput' function hook '_moveLib64'
calling 'fixupOutput' function hook '_moveSbin'
calling 'fixupOutput' function hook '_moveSystemdUserUnits'
calling 'fixupOutput' function hook 'patchShebangsAuto'
patching script interpreter paths in /nix/store/34f1fmwz149z63rf20cbgkp1f0frmakw-meson-1.5.0-dist
calling 'fixupOutput' function hook '_pruneLibtoolFiles'
calling 'fixupOutput' function hook '_doStrip'
evaling implicit 'postFixup' string hook
Rewriting #!/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3.12 to #!/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4
wrapping `/nix/store/h0246rcfmxpfp0ady4ha80cdz4nsc228-meson-1.5.0/bin/meson'...
/nix/store/h0246rcfmxpfp0ady4ha80cdz4nsc228-meson-1.5.0/bin /private/tmp/nix-build-meson-1.5.0.drv-1/source
/private/tmp/nix-build-meson-1.5.0.drv-1/source
substituteStream() in derivation meson-1.5.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '/nix/store/h0246rcfmxpfp0ady4ha80cdz4nsc228-meson-1.5.0/share/bash-completion/completions/meson')
calling 'postFixup' function hook 'pythonRemoveTestsDir'
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
calling 'postFixup' function hook '_makeSymlinksRelativeInAllOutputs'
calling 'postFixup' function hook '_multioutPropagateDev'
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Running phase: installCheckPhase
patching script interpreter paths in test cases
test cases/unit/26 install umask/subdir/sayhello: interpreter directive changed from "#!/bin/sh" to "/nix/store/mmpc6rwfnx00ph48hd76hym2ibh5pq1p-bash-5.2p26/bin/sh"
test cases/unit/11 cross prog/some_cross_tool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/unit/11 cross prog/sometool.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/unit/101 relative find program/foo.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/unit/90 devenv/test-devenv.py: interpreter directive changed from "#! /usr/bin/python" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python"
test cases/unit/67 test env value/test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/unit/35 dist script/replacer.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/unit/2 testsetups/envcheck.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/unit/70 cross test passed/exewrapper.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/unit/45 native dep pkgconfig var/cross_pkgconfig.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/unit/60 identity cross/host_wrapper.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/unit/60 identity cross/build_wrapper.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/linuxlike/14 static dynamic linkage/verify_static.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/python3/3 cython/cytest.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/python3/1 basic/prog.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/python3/1 basic/subdir/subprog.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/python3/2 extmodule/blaster.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/native/5 install script/wrap.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/native/3 pipeline/depends/copyrunner.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/python/8 different python versions/blaster.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python"
test cases/python/3 cython/cytest.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/python/1 basic/prog.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/python/1 basic/subdir/subprog.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/python/2 extmodule/blaster.py.in: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/python/2 extmodule/subinst/submod/printer.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/python/2 extmodule/subinst/printer.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/failing test/3 ambiguous/test_runner.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mmpc6rwfnx00ph48hd76hym2ibh5pq1p-bash-5.2p26/bin/sh"
test cases/rust/19 structured sources/gen.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/rust/19 structured sources/no_copy_test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/rust/5 polyglot static/overflow_size_checks.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/rust/16 internal c dependencies/test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/cython/1 basic/cytest.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/cython/2 generated sources/generator.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/failing/67 override used/other.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/failing/67 override used/something.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/failing/41 custom target outputs not matching install_dirs/generator.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/failing/68 run_command unclean exit/returncode.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/48 file grabber/grabber.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mmpc6rwfnx00ph48hd76hym2ibh5pq1p-bash-5.2p26/bin/sh"
test cases/common/52 object generator/obj_generator.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/33 run program/scripts/hello.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/mmpc6rwfnx00ph48hd76hym2ibh5pq1p-bash-5.2p26/bin/sh"
test cases/common/125 configure file in generator/src/gen.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/51 run target/check_exists.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/51 run target/configure.in: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/51 run target/fakeburner.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/182 find override/subdir/converter.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/182 find override/subdir/gencodegen.py.in: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/182 find override/subprojects/sub2/prog-version.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/182 find override/prog-version.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/65 build always/version_gen.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/242 custom target feed/my_compiler.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/230 external project/libfoo/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/mmpc6rwfnx00ph48hd76hym2ibh5pq1p-bash-5.2p26/bin/sh"
test cases/common/58 multiple generators/mygen.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/53 install script/customtarget.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/53 install script/myinstall.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/168 preserve gendir/genprog.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/169 source in dep/generated/genheader.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/95 manygen/subdir/manygen.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/110 allgenerate/converter.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/97 find program path/program.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/71 ctarget dependency/gen1.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/71 ctarget dependency/gen2.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/41 test args/tester.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/140 custom target multiple outputs/generator.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/227 very long command line/name_gen.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/227 very long command line/codegen.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/49 custom target/my_compiler.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/49 custom target/depfile/dep.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/208 link custom/custom_stlib.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/121 object only target/obj_generator.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/170 generator link whole/generator.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/90 gen extra/srcgen.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/70 external test program/mytest.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/54 custom target source output/generator.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/50 custom target chain/my_compiler.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/50 custom target chain/usetarget/subcomp.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/50 custom target chain/my_compiler2.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/66 vcstag/version.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/14 configure file/generator.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/14 configure file/generator-deps.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/14 configure file/generator-without-input-file.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/92 test workdir/subdir/checker.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/144 link depends custom target/make_file.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/8 install/gendir.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/86 private include/stlib/compiler.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/186 test depends/gen.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/186 test depends/test.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/105 generatorcustom/gen.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/105 generatorcustom/catter.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/105 generatorcustom/gen-resx.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/common/109 custom target capture/my_compiler.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/windows/10 vs module defs generated custom target/subdir/make_def.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/windows/14 resources with custom target depend_files/ico/gen-ico.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/windows/12 resources with custom targets/res/gen-res.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/frameworks/7 gnome/gir/prog.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/frameworks/7 gnome/gir/copy.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/frameworks/11 gir subproject/gir/prog.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
test cases/frameworks/6 gettext/data3/verify.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python3"
removed 'test cases/common/66 vcstag/tagprog.c'
removed 'test cases/common/66 vcstag/version.py'
removed 'test cases/common/66 vcstag/meson.build'
removed 'test cases/common/66 vcstag/vcstag.c.in'
removed directory 'test cases/common/66 vcstag'
removed 'test cases/linuxlike/6 subdir include order/subdir/glib.h'
removed directory 'test cases/linuxlike/6 subdir include order/subdir'
removed 'test cases/linuxlike/6 subdir include order/meson.build'
removed 'test cases/linuxlike/6 subdir include order/prog.c'
removed directory 'test cases/linuxlike/6 subdir include order'
removed 'test cases/linuxlike/9 compiler checks with dependencies/meson.build'
removed directory 'test cases/linuxlike/9 compiler checks with dependencies'
removed 'test cases/linuxlike/14 static dynamic linkage/verify_static.py'
removed 'test cases/linuxlike/14 static dynamic linkage/meson.build'
removed 'test cases/linuxlike/14 static dynamic linkage/main.c'
removed directory 'test cases/linuxlike/14 static dynamic linkage'
removed 'test cases/osx/7 bitcode/vis.h'
removed 'test cases/osx/7 bitcode/test.json'
removed 'test cases/osx/7 bitcode/libbar.mm'
removed 'test cases/osx/7 bitcode/libfoo.m'
removed 'test cases/osx/7 bitcode/meson.build'
removed 'test cases/osx/7 bitcode/libfile.c'
removed directory 'test cases/osx/7 bitcode'
Meson build system 1.5.0 Project Tests
Using python 3.12.4 (main, Jun  6 2024, 18:26:44) [Clang 16.0.6 ] ('/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python')

host machine compilers

c      : [clang]    clang (clang 16.0.6 "clang version 16.0.6")
cpp    : [clang]    clang++ (clang 16.0.6 "clang version 16.0.6")
cs     : [not found]
cuda   : [not found]
cython : [not found]
d      : [not found]
fortran: [not found]
java   : [not found]
masm   : [not found]
nasm   : [not found]
objc   : [clang]    clang (clang 16.0.6)
objcpp : [clang]    clang++ (clang 16.0.6)
rust   : [not found]
swift  : [not found]
vala   : [not found]

tools

ninja  : /nix/store/izd26v14c1na84agdax2cf50gf5wjnm1-ninja-1.12.1/bin/ninja (1.12.1)
cmake  : not found
hotdoc : not found

Checking that configuring works...
Checking that introspect works...
Checking that building works...
Checking that testing works...
Checking that installing works...

Running tests with 12 workers

[1mNot running cmake tests.[0m


[1mRunning common tests.[0m

[1;33m [SKIPPED] [0m  common: [1m114 skip[0m
[1mReason:[0m this test is always skipped.
[1;33m [SKIPPED] [0m  common: [1m119 cpp and asm[0m
[1mReason:[0m unsupported cpu:aarch64
[1;33m [SKIPPED] [0m  common: [1m127 generated assembly[0m
[1mReason:[0m unsupported cpu family: aarch64
[1;33m [SKIPPED] [0m  common: [1m133 c cpp and asm[0m
[1mReason:[0m unsupported cpu:aarch64
[1;33m [SKIPPED] [0m  common: [1m156 config tool variable[0m
[1mReason:[0m LLVM not installed.
[1;33m [SKIPPED] [0m  common: [1m173 as-needed[0m
[1mReason:[0m the macos linker is too smart for this test
[1;31m  [ERROR]  [0m  common: [1m184 openmp[0m
[1mDuring:[0m configure
[1mReason:[0m Generating the build system failed.
[1;33m [SKIPPED] [0m  common: [1m219 include_type dependency[0m
[1mReason:[0m boost was not found
[1;33m [SKIPPED] [0m  common: [1m272 unity[0m
[1mReason:[0m unity builds not enabled

[1mRunning native tests.[0m


[1mRunning warning-meson tests.[0m

[1;33m [SKIPPED] [0m  warning: [1m3 fallback consistency[0m
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  warning: [1m4 fallback consistency[0m
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  warning: [1m5 fallback consistency[0m
[1mReason:[0m not run because preconditions were not met

[1mRunning failing-meson tests.[0m

[1;33m [SKIPPED] [0m  failing: [1m32 exe static shared[0m
[1mReason:[0m test only fails on Linux and BSD
[1;33m [SKIPPED] [0m  failing: [1m63 wrong boost module[0m
[1mReason:[0m test requires boost
[1;33m [SKIPPED] [0m  failing: [1m79 gtest dependency with version[0m
[1mReason:[0m test requires gtest
[1;33m [SKIPPED] [0m  failing: [1m80 dub library[0m
[1mReason:[0m test requires D compiler
[1;33m [SKIPPED] [0m  failing: [1m81 dub executable[0m
[1mReason:[0m test requires D compiler
[1;33m [SKIPPED] [0m  failing: [1m82 dub compiler[0m    (warning_level=1)
[1mReason:[0m test requires D compiler
[1;33m [SKIPPED] [0m  failing: [1m93 no native compiler[0m
[1mReason:[0m test only applicable when cross building.
[1;33m [SKIPPED] [0m  failing: [1m109 cmake executable dependency[0m
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  failing: [1m111 nonsensical bindgen[0m
[1mReason:[0m test requires rust compiler
[1;33m [SKIPPED] [0m  failing: [1m116 structured source empty string[0m
[1mReason:[0m Rust is required but not found.
[1;33m [SKIPPED] [0m  failing: [1m117 structured_sources conflicts[0m
[1mReason:[0m Rust is required but not found.
[1;33m [SKIPPED] [0m  failing: [1m119 cmake subproject error[0m
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  failing: [1m126 generator host binary[0m
[1mReason:[0m test requires that build machine cannot run host binaries

[1mRunning failing-build tests.[0m

[1;33m [SKIPPED] [0m  failing build: [1m3 cmake subproject isolation[0m
[1mReason:[0m not run because preconditions were not met

[1mRunning failing-test tests.[0m


[1mRunning keyval tests.[0m


[1mRunning platform-osx tests.[0m

[1;33m [SKIPPED] [0m  osx: [1m3 has function xcode8[0m
[1mReason:[0m Test needs XCode 8.
[1;31m  [ERROR]  [0m  osx: [1m9 framework recasting[0m
[1mDuring:[0m configure
[1mReason:[0m Generating the build system failed.

[1mNot running platform-windows tests.[0m


[1mNot running platform-linux tests.[0m


[1mNot running java tests.[0m


[1mNot running C# tests.[0m


[1mNot running vala tests.[0m


[1mNot running cython tests.[0m


[1mNot running rust tests.[0m


[1mNot running d tests.[0m


[1mRunning objective c tests.[0m

[1;33m [SKIPPED] [0m  objc: [1m5 objfw[0m
[1mReason:[0m Need objfw dependency

[1mRunning objective c++ tests.[0m

[1;33m [SKIPPED] [0m  objcpp: [1m3 objfw[0m
[1mReason:[0m Need objfw dependency

[1mNot running fortran tests.[0m


[1mNot running swift tests.[0m


[1mNot running cuda tests.[0m


[1mRunning python3 tests.[0m

[1;33m [SKIPPED] [0m  python3: [1m3 cython[0m
[1mReason:[0m Cython3 or Python3 libraries not found, skipping test.

[1mRunning python tests.[0m

[1;33m [SKIPPED] [0m  python: [1m3 cython[0m
[1mReason:[0m Cython3 not found.
[1;33m [SKIPPED] [0m  python: [1m8 different python versions[0m    (python=pypy)
[1mReason:[0m Python not found, skipping test.
[1;33m [SKIPPED] [0m  python: [1m8 different python versions[0m    (python=pypy3)
[1mReason:[0m Python not found, skipping test.
[1;33m [SKIPPED] [0m  python: [1m8 different python versions[0m    (python=python2)
[1mReason:[0m Python not found, skipping test.

[1mNot running fpga tests.[0m


[1mRunning frameworks tests.[0m

[1;33m [SKIPPED] [0m  frameworks: [1m1 boost[0m    (static=false)
[1mReason:[0m boost not found.
[1;33m [SKIPPED] [0m  frameworks: [1m1 boost[0m    (static=false b_vscrt=md)
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m1 boost[0m    (static=false b_vscrt=mdd)
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m1 boost[0m    (static=true)
[1mReason:[0m boost not found.
[1;33m [SKIPPED] [0m  frameworks: [1m1 boost[0m    (static=true b_vscrt=md)
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m1 boost[0m    (static=true b_vscrt=mdd)
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m1 boost[0m    (static=true b_vscrt=mt)
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m1 boost[0m    (static=true b_vscrt=mtd)
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m2 gtest[0m
[1mReason:[0m gtest not installed.
[1;33m [SKIPPED] [0m  frameworks: [1m3 gmock[0m
[1mReason:[0m gtest not installed.
[1;33m [SKIPPED] [0m  frameworks: [1m4 qt[0m    (method=config-tool)
[1mReason:[0m qt5 not found.
[1;33m [SKIPPED] [0m  frameworks: [1m4 qt[0m    (method=pkg-config)
[1mReason:[0m qt5 not found.
[1;33m [SKIPPED] [0m  frameworks: [1m4 qt[0m    (method=qmake)
[1mReason:[0m qt5 not found.
[1;33m [SKIPPED] [0m  frameworks: [1m5 protocol buffers[0m
[1mReason:[0m protoc tool and/or protobuf pkg-config dependency not found
[1;33m [SKIPPED] [0m  frameworks: [1m6 gettext[0m    (static=false)
[1mReason:[0m gettext not found.
[1;33m [SKIPPED] [0m  frameworks: [1m6 gettext[0m    (static=true)
[1mReason:[0m gettext not found.
[1;33m [SKIPPED] [0m  frameworks: [1m7 gnome[0m
[1mReason:[0m glib not found.
[1;33m [SKIPPED] [0m  frameworks: [1m8 flex[0m
[1mReason:[0m flex not found.
[1;33m [SKIPPED] [0m  frameworks: [1m10 gtk-doc[0m
[1mReason:[0m gtkdoc not found.
[1;33m [SKIPPED] [0m  frameworks: [1m11 gir subproject[0m
[1mReason:[0m g-ir-scanner not found.
[1;33m [SKIPPED] [0m  frameworks: [1m12 multiple gir[0m
[1mReason:[0m g-ir-scanner not found.
[1;33m [SKIPPED] [0m  frameworks: [1m13 yelp[0m
[1mReason:[0m itstool not found.
[1;33m [SKIPPED] [0m  frameworks: [1m14 doxygen[0m
[1mReason:[0m doxygen not found.
[1;33m [SKIPPED] [0m  frameworks: [1m15 llvm[0m    (method=cmake link-static=False)
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m15 llvm[0m    (method=cmake link-static=True)
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m15 llvm[0m    (method=combination link-static=False)
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m15 llvm[0m    (method=combination link-static=True)
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m15 llvm[0m    (method=config-tool link-static=False)
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m15 llvm[0m    (method=config-tool link-static=True)
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m16 sdl2[0m    (method=auto)
[1mReason:[0m sdl2 not found.
[1;33m [SKIPPED] [0m  frameworks: [1m16 sdl2[0m    (method=cmake)
[1mReason:[0m sdl2 not found.
[1;33m [SKIPPED] [0m  frameworks: [1m16 sdl2[0m    (method=config-tool)
[1mReason:[0m sdl2 not found.
[1;33m [SKIPPED] [0m  frameworks: [1m16 sdl2[0m    (method=extraframework)
[1mReason:[0m sdl2 not found.
[1;33m [SKIPPED] [0m  frameworks: [1m16 sdl2[0m    (method=pkg-config)
[1mReason:[0m sdl2 not found.
[1;33m [SKIPPED] [0m  frameworks: [1m16 sdl2[0m    (method=sdlconfig)
[1mReason:[0m sdl2 not found.
[1;33m [SKIPPED] [0m  frameworks: [1m17 mpi[0m    (method=auto)
[1mReason:[0m MPI not found, skipping.
[1;33m [SKIPPED] [0m  frameworks: [1m17 mpi[0m    (method=config-tool)
[1mReason:[0m MPI not found, skipping.
[1;33m [SKIPPED] [0m  frameworks: [1m17 mpi[0m    (method=pkg-config)
[1mReason:[0m MPI not found, skipping.
[1;33m [SKIPPED] [0m  frameworks: [1m17 mpi[0m    (method=system)
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m18 vulkan[0m
[1mReason:[0m vulkan not found.
[1;33m [SKIPPED] [0m  frameworks: [1m19 pcap[0m
[1mReason:[0m pcap not found.
[1;33m [SKIPPED] [0m  frameworks: [1m20 cups[0m
[1mReason:[0m cups not found.
[1;33m [SKIPPED] [0m  frameworks: [1m21 libwmf[0m
[1mReason:[0m libwmf-config not installed
[1;33m [SKIPPED] [0m  frameworks: [1m22 gir link order[0m
[1mReason:[0m glib not found.
[1;33m [SKIPPED] [0m  frameworks: [1m23 hotdoc[0m
[1mReason:[0m not run because preconditions were not met
[1;33m [SKIPPED] [0m  frameworks: [1m24 libgcrypt[0m
[1mReason:[0m libgcrypt-config not installed
[1;33m [SKIPPED] [0m  frameworks: [1m25 hdf5[0m    (method=config-tool)
[1mReason:[0m HDF5 C library not found.
[1;33m [SKIPPED] [0m  frameworks: [1m25 hdf5[0m    (method=pkg-config)
[1mReason:[0m HDF5 C library not found.
[1;33m [SKIPPED] [0m  frameworks: [1m26 netcdf[0m
[1mReason:[0m NetCDF C library not found, skipping NetCDF framework tests.
[1;33m [SKIPPED] [0m  frameworks: [1m27 gpgme[0m
[1mReason:[0m gpgme-config not installed
[1;33m [SKIPPED] [0m  frameworks: [1m28 gir link order 2[0m
[1mReason:[0m gobject not found.
[1;33m [SKIPPED] [0m  frameworks: [1m30 scalapack[0m
[1mReason:[0m MPI library not available
[1;33m [SKIPPED] [0m  frameworks: [1m31 curses[0m    (method=config-tool)
[1mReason:[0m Curses library not found
[1;33m [SKIPPED] [0m  frameworks: [1m31 curses[0m    (method=pkg-config)
[1mReason:[0m Curses library not found
[1;33m [SKIPPED] [0m  frameworks: [1m31 curses[0m    (method=system)
[1mReason:[0m Curses library not found
[1;33m [SKIPPED] [0m  frameworks: [1m34 gir static lib[0m
[1mReason:[0m g-ir-scanner not found.
[1;33m [SKIPPED] [0m  frameworks: [1m36 gtkdoc cpp[0m
[1mReason:[0m gtkdoc not found.
[1;33m [SKIPPED] [0m  frameworks: [1m37 gir cpp[0m
[1mReason:[0m gobject-introspection not found.

[1mRunning nasm tests.[0m

[1;33m [SKIPPED] [0m  nasm: [1m1 configure file[0m
[1mReason:[0m nasm only supported for x86 and x86_64
[1;33m [SKIPPED] [0m  nasm: [1m2 asm language[0m
[1mReason:[0m nasm only supported for x86 and x86_64
[1;33m [SKIPPED] [0m  nasm: [1m3 nasm only[0m
[1mReason:[0m nasm not found
[1;33m [SKIPPED] [0m  nasm: [1m4 through configure[0m
[1mReason:[0m nasm not found

[1mNot running wasm tests.[0m


[1mNot running wayland tests.[0m


[1mRunning format tests.[0m


Total configuration time: 738.38s
Total build time:         185.42s
Total test time:          192.47s

Mesonlogs of failing tests


[31m========================================[0m common: [1m184 openmp[0m [31m========================================[0m
 

[1mFailed during:[0m configure
[1mReason:[0m Generating the build system failed.
 

(inprocess) $ setup --prefix /usr --libdir lib 'test cases/common/184 openmp' '/private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee' --backend=ninja
Included file /private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-logs/meson-log.txt:
Build started at 2024-07-11T11:22:10.013505
Main binary: /nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python
Build Options: -Dprefix=/usr -Dlibdir=lib -Dbackend=ninja
Python system: Darwin
The Meson build system
Version: 1.5.0
Source dir: /private/tmp/nix-build-meson-1.5.0.drv-1/source/test cases/common/184 openmp
Build dir: /private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee
Build type: native build
Project name: openmp
Project version: undefined
-----------
Detecting compiler via: `clang --version` -> 0
stdout:
clang version 16.0.6
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/4j9s64zbybwdyfysqcdx6s8h2jzqxkxz-clang-16.0.6/bin
-----------
Running command: -cpp -x c -E -dM -
pre-processor extraction using -cpp -x c failed, falling back w/o lang
Running command: -E -dM -
-----
-----------
Detecting linker via: `clang -Wl,--version` -> 1
stderr:
ld: unknown option: --version
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-----------
-----------
Detecting Apple linker via: `clang -Wl,-v` -> 1
stderr:
@(#)PROGRAM:ld  PROJECT:ld64-609
BUILD 00:00:00 Jan  1 1980
configured to support archs: armv6 armv7 armv7s arm64 arm64e arm64_32 i386 x86_64 x86_64h armv6m armv7k armv7m armv7em (tvOS)
Library search paths:
	/nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6/lib
	/nix/store/yy3farvv3kj0rz7d6aa6fsdycqqsc92n-compiler-rt-libc-16.0.6/lib
	/nix/store/pcck47s7xya6igripvvf96id9vc3dyzl-zlib-1.3.1/lib
	/nix/store/4rgrx7b55y1khqpq5zzjlbwadybnrjnh-libobjc-11.0.0/lib
	/nix/store/rzbnnb86x9jpwixq9jnnc05cw2pa3k2f-openldap-2.6.7/lib
	/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/lib
	/nix/store/zdnlaxsrbpizn0v1mdzqkzaliasn4zrg-libSystem-11.0.0/lib
	/nix/store/gdrk5j66izggx5acc9s9vl2q466llmkg-clang-16.0.6-lib/lib
	/nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6/lib
Framework search paths:
	/nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
	/nix/store/5383szlp050b0b82idqpa2cdz1ds62r7-apple-framework-AppKit-11.0.0/Library/Frameworks
	/nix/store/75bw3q7ky1klc3gbl12bz07llw7w86yh-apple-framework-ApplicationServices-11.0.0/Library/Frameworks
	/nix/store/wagah3rq03navkrv02yxxqx7isd5hhlp-apple-framework-ColorSync-11.0.0/Library/Frameworks
	/nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
	/nix/store/dq1mi9v66pc0pakd3g2dw52pg7s7bj0w-apple-framework-CoreGraphics-11.0.0/Library/Frameworks
	/nix/store/javci47q5i4qjrnhxnachmq0dsmggpj8-apple-framework-IOKit-11.0.0/Library/Frameworks
	/nix/store/ccp42jqarrd80sx1v9sawbzfff6j3nyb-apple-framework-SystemConfiguration-11.0.0/Library/Frameworks
	/nix/store/pad502s2wr9i9mr7hi8vcz559g17skbp-apple-framework-Security-11.0.0/Library/Frameworks
	/nix/store/3jbjcq22nc9kf5k4nly1g6yzcic01b29-apple-framework-CoreServices-11.0.0/Library/Frameworks
	/nix/store/kggf2i6g2fh2ck36p4115ifsyl683m6r-apple-framework-CFNetwork-11.0.0/Library/Frameworks
	/nix/store/1li46qi6ysv8xi1g793pkqrm143j04wi-apple-framework-CoreAudio-11.0.0/Library/Frameworks
	/nix/store/78dlmfby8xfnahqfv2s0sqqrg1mdns3g-apple-framework-CoreAudioTypes-11.0.0/Library/Frameworks
	/nix/store/7bxhgrxmwkgpn8dvpv1dszffgdzk1syz-apple-framework-DiskArbitration-11.0.0/Library/Frameworks
	/nix/store/nnpjzq9apfb0nqgz1a0jjwpnyk5gxijp-apple-framework-NetFS-11.0.0/Library/Frameworks
	/nix/store/vyax3a23c8wfa2bifcv0carwrx479vrn-apple-framework-ServiceManagement-11.0.0/Library/Frameworks
	/nix/store/gwqj7cdi14abcpkwhn1nkmvmm1iv7wqf-apple-framework-CoreText-11.0.0/Library/Frameworks
	/nix/store/g8d8sa67r3xdz20dvqp1j498scffgh3x-apple-framework-ImageIO-11.0.0/Library/Frameworks
	/nix/store/d2ab4fzb4pf6rjkq3x5fn264yp746j7a-apple-framework-AudioToolbox-11.0.0/Library/Frameworks
	/nix/store/g2b5j181pv7xqdwrap2f71hdjmy0lqnj-apple-private-framework-AudioToolboxCore-11.0.0/Library/Frameworks
	/nix/store/dgma98i01lbhki4j9b8rqmblgg9731q8-apple-framework-Carbon-11.0.0/Library/Frameworks
	/nix/store/zdknnck576jxq872q6h71qmbdpbzpmy6-apple-framework-Foundation-11.0.0/Library/Frameworks
	/nix/store/ssna25lc0hr06i2agmz4m21xx1lzwywk-apple-framework-Combine-11.0.0/Library/Frameworks
	/nix/store/lxlpg4dwan442bg5927pzpicjwds5857-apple-framework-QuartzCore-11.0.0/Library/Frameworks
	/nix/store/29cv17vcxab5mhpd5qg5pq4vz99y45b6-apple-framework-CoreImage-11.0.0/Library/Frameworks
	/nix/store/7hglx691nyrda66mxl693v315szw4mcf-apple-framework-CoreVideo-11.0.0/Library/Frameworks
	/nix/store/6xjsddspxq912vrp3kir3bvn7gxjsmi6-apple-framework-IOSurface-11.0.0/Library/Frameworks
	/nix/store/8iy54f83n8i72iw6w5jgg795anib4hz6-apple-framework-Metal-11.0.0/Library/Frameworks
	/nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0/Library/Frameworks
	/nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0/Library/Frameworks
	/nix/store/rc0vb1wicaxr092qj6akpyj2crg9692k-apple-framework-OpenCL-11.0.0/Library/Frameworks
	/nix/store/ipvq1y8w6ayjvprc2kl9h3i3liwf8rcs-apple-framework-CoreMIDI-11.0.0/Library/Frameworks
	/nix/store/y9ph68jw4263395pj5bkpcffzps17ln5-apple-framework-AudioUnit-11.0.0/Library/Frameworks
	/nix/store/zkpr4maxjjimpk045sc1vxam7150l3ac-apple-framework-CloudKit-11.0.0/Library/Frameworks
	/nix/store/hv0i7wzzl0yzsh4ya9r877ac1p6yspg1-apple-framework-CoreLocation-11.0.0/Library/Frameworks
	/nix/store/b9psy1vb2715ww6zs3crclj7fnfpqz5w-apple-framework-CoreData-11.0.0/Library/Frameworks
	/nix/store/qyp3nayr2rpfz4v4x3yar5pg5ggr5g04-apple-private-framework-UIFoundation-11.0.0/Library/Frameworks
	/nix/store/cdnk38zx9qb355cw3zymxk8kxwjrgbhm-apple-framework-Cocoa-11.0.0/Library/Frameworks
	/nix/store/b3dgxjav1pf1g1q90vq374pfcg32f1h6-apple-framework-LDAP-11.0.0/Library/Frameworks
	/nix/store/q2zfirdvkgk7xm8nlbg2rxj2bjyxqcvk-apple-framework-OpenAL-11.0.0/Library/Frameworks
	/nix/store/zdbn5dc2rrmw37jzj09xa0p932q6v28g-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
Undefined symbols for architecture arm64:
  "_main", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-----------
Sanity testing C compiler: clang
Is cross compiler: False.
Sanity check compiler command line: clang sanitycheckc.c -o sanitycheckc.exe
Sanity check compile stdout:

-----
Sanity check compile stderr:

-----
C compiler for the host machine: clang (clang 16.0.6 "clang version 16.0.6")
C linker for the host machine: clang ld64 609
-----------
Detecting archiver via: `ar --version` -> 0
stdout:
LLVM (http://llvm.org/):
  LLVM version 16.0.6
  Optimized build.
-----------
-----------
Detecting compiler via: `clang --version` -> 0
stdout:
clang version 16.0.6
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/4j9s64zbybwdyfysqcdx6s8h2jzqxkxz-clang-16.0.6/bin
-----------
Running command: -cpp -x c -E -dM -
pre-processor extraction using -cpp -x c failed, falling back w/o lang
Running command: -E -dM -
-----
-----------
Detecting linker via: `clang -Wl,--version` -> 1
stderr:
ld: unknown option: --version
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-----------
-----------
Detecting Apple linker via: `clang -Wl,-v` -> 1
stderr:
@(#)PROGRAM:ld  PROJECT:ld64-609
BUILD 00:00:00 Jan  1 1980
configured to support archs: armv6 armv7 armv7s arm64 arm64e arm64_32 i386 x86_64 x86_64h armv6m armv7k armv7m armv7em (tvOS)
Library search paths:
	/nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6/lib
	/nix/store/yy3farvv3kj0rz7d6aa6fsdycqqsc92n-compiler-rt-libc-16.0.6/lib
	/nix/store/pcck47s7xya6igripvvf96id9vc3dyzl-zlib-1.3.1/lib
	/nix/store/4rgrx7b55y1khqpq5zzjlbwadybnrjnh-libobjc-11.0.0/lib
	/nix/store/rzbnnb86x9jpwixq9jnnc05cw2pa3k2f-openldap-2.6.7/lib
	/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/lib
	/nix/store/zdnlaxsrbpizn0v1mdzqkzaliasn4zrg-libSystem-11.0.0/lib
	/nix/store/gdrk5j66izggx5acc9s9vl2q466llmkg-clang-16.0.6-lib/lib
	/nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6/lib
Framework search paths:
	/nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
	/nix/store/5383szlp050b0b82idqpa2cdz1ds62r7-apple-framework-AppKit-11.0.0/Library/Frameworks
	/nix/store/75bw3q7ky1klc3gbl12bz07llw7w86yh-apple-framework-ApplicationServices-11.0.0/Library/Frameworks
	/nix/store/wagah3rq03navkrv02yxxqx7isd5hhlp-apple-framework-ColorSync-11.0.0/Library/Frameworks
	/nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
	/nix/store/dq1mi9v66pc0pakd3g2dw52pg7s7bj0w-apple-framework-CoreGraphics-11.0.0/Library/Frameworks
	/nix/store/javci47q5i4qjrnhxnachmq0dsmggpj8-apple-framework-IOKit-11.0.0/Library/Frameworks
	/nix/store/ccp42jqarrd80sx1v9sawbzfff6j3nyb-apple-framework-SystemConfiguration-11.0.0/Library/Frameworks
	/nix/store/pad502s2wr9i9mr7hi8vcz559g17skbp-apple-framework-Security-11.0.0/Library/Frameworks
	/nix/store/3jbjcq22nc9kf5k4nly1g6yzcic01b29-apple-framework-CoreServices-11.0.0/Library/Frameworks
	/nix/store/kggf2i6g2fh2ck36p4115ifsyl683m6r-apple-framework-CFNetwork-11.0.0/Library/Frameworks
	/nix/store/1li46qi6ysv8xi1g793pkqrm143j04wi-apple-framework-CoreAudio-11.0.0/Library/Frameworks
	/nix/store/78dlmfby8xfnahqfv2s0sqqrg1mdns3g-apple-framework-CoreAudioTypes-11.0.0/Library/Frameworks
	/nix/store/7bxhgrxmwkgpn8dvpv1dszffgdzk1syz-apple-framework-DiskArbitration-11.0.0/Library/Frameworks
	/nix/store/nnpjzq9apfb0nqgz1a0jjwpnyk5gxijp-apple-framework-NetFS-11.0.0/Library/Frameworks
	/nix/store/vyax3a23c8wfa2bifcv0carwrx479vrn-apple-framework-ServiceManagement-11.0.0/Library/Frameworks
	/nix/store/gwqj7cdi14abcpkwhn1nkmvmm1iv7wqf-apple-framework-CoreText-11.0.0/Library/Frameworks
	/nix/store/g8d8sa67r3xdz20dvqp1j498scffgh3x-apple-framework-ImageIO-11.0.0/Library/Frameworks
	/nix/store/d2ab4fzb4pf6rjkq3x5fn264yp746j7a-apple-framework-AudioToolbox-11.0.0/Library/Frameworks
	/nix/store/g2b5j181pv7xqdwrap2f71hdjmy0lqnj-apple-private-framework-AudioToolboxCore-11.0.0/Library/Frameworks
	/nix/store/dgma98i01lbhki4j9b8rqmblgg9731q8-apple-framework-Carbon-11.0.0/Library/Frameworks
	/nix/store/zdknnck576jxq872q6h71qmbdpbzpmy6-apple-framework-Foundation-11.0.0/Library/Frameworks
	/nix/store/ssna25lc0hr06i2agmz4m21xx1lzwywk-apple-framework-Combine-11.0.0/Library/Frameworks
	/nix/store/lxlpg4dwan442bg5927pzpicjwds5857-apple-framework-QuartzCore-11.0.0/Library/Frameworks
	/nix/store/29cv17vcxab5mhpd5qg5pq4vz99y45b6-apple-framework-CoreImage-11.0.0/Library/Frameworks
	/nix/store/7hglx691nyrda66mxl693v315szw4mcf-apple-framework-CoreVideo-11.0.0/Library/Frameworks
	/nix/store/6xjsddspxq912vrp3kir3bvn7gxjsmi6-apple-framework-IOSurface-11.0.0/Library/Frameworks
	/nix/store/8iy54f83n8i72iw6w5jgg795anib4hz6-apple-framework-Metal-11.0.0/Library/Frameworks
	/nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0/Library/Frameworks
	/nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0/Library/Frameworks
	/nix/store/rc0vb1wicaxr092qj6akpyj2crg9692k-apple-framework-OpenCL-11.0.0/Library/Frameworks
	/nix/store/ipvq1y8w6ayjvprc2kl9h3i3liwf8rcs-apple-framework-CoreMIDI-11.0.0/Library/Frameworks
	/nix/store/y9ph68jw4263395pj5bkpcffzps17ln5-apple-framework-AudioUnit-11.0.0/Library/Frameworks
	/nix/store/zkpr4maxjjimpk045sc1vxam7150l3ac-apple-framework-CloudKit-11.0.0/Library/Frameworks
	/nix/store/hv0i7wzzl0yzsh4ya9r877ac1p6yspg1-apple-framework-CoreLocation-11.0.0/Library/Frameworks
	/nix/store/b9psy1vb2715ww6zs3crclj7fnfpqz5w-apple-framework-CoreData-11.0.0/Library/Frameworks
	/nix/store/qyp3nayr2rpfz4v4x3yar5pg5ggr5g04-apple-private-framework-UIFoundation-11.0.0/Library/Frameworks
	/nix/store/cdnk38zx9qb355cw3zymxk8kxwjrgbhm-apple-framework-Cocoa-11.0.0/Library/Frameworks
	/nix/store/b3dgxjav1pf1g1q90vq374pfcg32f1h6-apple-framework-LDAP-11.0.0/Library/Frameworks
	/nix/store/q2zfirdvkgk7xm8nlbg2rxj2bjyxqcvk-apple-framework-OpenAL-11.0.0/Library/Frameworks
	/nix/store/zdbn5dc2rrmw37jzj09xa0p932q6v28g-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
Undefined symbols for architecture arm64:
  "_main", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-----------
Sanity testing C compiler: clang
Is cross compiler: False.
Sanity check compiler command line: clang sanitycheckc.c -o sanitycheckc.exe
Sanity check compile stdout:

-----
Sanity check compile stderr:

-----
Running test binary command:  '/private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/sanitycheckc.exe'
C compiler for the build machine: clang (clang 16.0.6 "clang version 16.0.6")
C linker for the build machine: clang ld64 609
-----------
Detecting archiver via: `ar --version` -> 0
stdout:
LLVM (http://llvm.org/):
  LLVM version 16.0.6
  Optimized build.
-----------
Build machine cpu family: aarch64
Build machine cpu: aarch64
Host machine cpu family: aarch64
Host machine cpu: aarch64
Target machine cpu family: aarch64
Target machine cpu: aarch64
Running compile:
Working directory:  /private/tmp/nix-build-meson-1.5.0.drv-1/tmp_02wcrz0
Code:

        
        #ifndef _OPENMP
        # define _OPENMP "MESON_GET_DEFINE_UNDEFINED_SENTINEL"
        #endif
        "MESON_GET_DEFINE_DELIMITER_START"
_OPENMP
"MESON_GET_DEFINE_DELIMITER_END"
-----------
Command line: `clang /private/tmp/nix-build-meson-1.5.0.drv-1/tmp_02wcrz0/testfile.c -E -P -fopenmp -P -O0 -Werror=implicit-function-declaration` -> 0
stdout:
"MESON_GET_DEFINE_DELIMITER_START"
201811
"MESON_GET_DEFINE_DELIMITER_END"
-----------
Running compile:
Working directory:  /private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/tmphgkdcel4
Code:

        #ifdef __has_include
         #if !__has_include("omp.h")
          #error "Header 'omp.h' could not be found"
         #endif
        #else
         #include <omp.h>
        #endif
-----------
Command line: `clang '/private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/tmphgkdcel4/testfile.c' -E -P -fopenmp -P -O0 -Werror=implicit-function-declaration` -> 1
stderr:
/private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/tmphgkdcel4/testfile.c:4:12: error: "Header 'omp.h' could not be found"
          #error "Header 'omp.h' could not be found"
           ^
1 error generated.
-----------
Running compile:
Working directory:  /private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/tmpk_v2ne4d
Code:

        #ifdef __has_include
         #if !__has_include("omp_lib.h")
          #error "Header 'omp_lib.h' could not be found"
         #endif
        #else
         #include <omp_lib.h>
        #endif
-----------
Command line: `clang '/private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/tmpk_v2ne4d/testfile.c' -E -P -fopenmp -P -O0 -Werror=implicit-function-declaration` -> 1
stderr:
/private/tmp/nix-build-meson-1.5.0.drv-1/source/b f39169dfee/meson-private/tmpk_v2ne4d/testfile.c:4:12: error: "Header 'omp_lib.h' could not be found"
          #error "Header 'omp_lib.h' could not be found"
           ^
1 error generated.
-----------
WARNING: OpenMP found but omp.h missing.
Run-time dependency OpenMP found: NO (tried system)

test cases/common/184 openmp/meson.build:20:9: ERROR: Dependency "openmp" not found, tried system


 

Traceback (most recent call last):
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/run_tests.py", line 304, in run_configure_inprocess
    returncode = mesonmain.run(commandlist, get_meson_script())
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/mesonmain.py", line 279, in run
    return CommandLineParser().run(args)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/mesonmain.py", line 190, in run
    return errorhandler(e, command)
           ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/mesonmain.py", line 31, in errorhandler
    raise e
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/mesonmain.py", line 188, in run
    return options.run_func(options)
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/msetup.py", line 364, in run
    app.generate()
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/msetup.py", line 187, in generate
    return self._generate(env, capture, vslite_ctx)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/msetup.py", line 226, in _generate
    intr.run()
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreter/interpreter.py", line 3032, in run
    super().run()
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 169, in run
    self.evaluate_codeblock(self.ast, start=1)
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 195, in evaluate_codeblock
    raise e
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 187, in evaluate_codeblock
    self.evaluate_statement(cur)
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 205, in evaluate_statement
    self.assignment(cur)
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 642, in assignment
    value = self.evaluate_statement(node.value)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 201, in evaluate_statement
    return self.function_call(cur)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 528, in function_call
    res = func(node, func_args, kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 799, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 799, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 799, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  [Previous line repeated 4 more times]
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 98, in wrapped
    ret = f(*wrapped_args, **wrapped_kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 116, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 250, in wrapper
    return f(*nargs, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 569, in wrapper
    return f(*wrapped_args, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreter/interpreter.py", line 1809, in func_dependency
    d = df.lookup(kwargs)
        ^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreter/dependencyfallbacks.py", line 354, in lookup
    dep = func(kwargs, func_args, func_kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreter/dependencyfallbacks.py", line 87, in _do_dependency
    dep = dependencies.find_external_dependency(name, self.environment, kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/dependencies/detect.py", line 165, in find_external_dependency
    raise DependencyException(f'Dependency "{name}" not found' +
mesonbuild.dependencies.base.DependencyException: Dependency "openmp" not found, tried system
 


[31m====================================[0m osx: [1m9 framework recasting[0m [31m====================================[0m
 

[1mFailed during:[0m configure
[1mReason:[0m Generating the build system failed.
 

(inprocess) $ setup --prefix /usr --libdir lib 'test cases/osx/9 framework recasting' '/private/tmp/nix-build-meson-1.5.0.drv-1/source/b d01bff197e' --backend=ninja
Included file /private/tmp/nix-build-meson-1.5.0.drv-1/source/b d01bff197e/meson-logs/meson-log.txt:
Build started at 2024-07-11T11:23:01.366725
Main binary: /nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/bin/python
Build Options: -Dprefix=/usr -Dlibdir=lib -Dbackend=ninja
Python system: Darwin
The Meson build system
Version: 1.5.0
Source dir: /private/tmp/nix-build-meson-1.5.0.drv-1/source/test cases/osx/9 framework recasting
Build dir: /private/tmp/nix-build-meson-1.5.0.drv-1/source/b d01bff197e
Build type: native build
Project name: framework recasting
Project version: undefined
-----------
Detecting compiler via: `clang --version` -> 0
stdout:
clang version 16.0.6
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/4j9s64zbybwdyfysqcdx6s8h2jzqxkxz-clang-16.0.6/bin
-----------
Running command: -cpp -x c -E -dM -
pre-processor extraction using -cpp -x c failed, falling back w/o lang
Running command: -E -dM -
-----
-----------
Detecting linker via: `clang -Wl,--version` -> 1
stderr:
ld: unknown option: --version
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-----------
-----------
Detecting Apple linker via: `clang -Wl,-v` -> 1
stderr:
@(#)PROGRAM:ld  PROJECT:ld64-609
BUILD 00:00:00 Jan  1 1980
configured to support archs: armv6 armv7 armv7s arm64 arm64e arm64_32 i386 x86_64 x86_64h armv6m armv7k armv7m armv7em (tvOS)
Library search paths:
	/nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6/lib
	/nix/store/yy3farvv3kj0rz7d6aa6fsdycqqsc92n-compiler-rt-libc-16.0.6/lib
	/nix/store/pcck47s7xya6igripvvf96id9vc3dyzl-zlib-1.3.1/lib
	/nix/store/4rgrx7b55y1khqpq5zzjlbwadybnrjnh-libobjc-11.0.0/lib
	/nix/store/rzbnnb86x9jpwixq9jnnc05cw2pa3k2f-openldap-2.6.7/lib
	/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/lib
	/nix/store/zdnlaxsrbpizn0v1mdzqkzaliasn4zrg-libSystem-11.0.0/lib
	/nix/store/gdrk5j66izggx5acc9s9vl2q466llmkg-clang-16.0.6-lib/lib
	/nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6/lib
Framework search paths:
	/nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
	/nix/store/5383szlp050b0b82idqpa2cdz1ds62r7-apple-framework-AppKit-11.0.0/Library/Frameworks
	/nix/store/75bw3q7ky1klc3gbl12bz07llw7w86yh-apple-framework-ApplicationServices-11.0.0/Library/Frameworks
	/nix/store/wagah3rq03navkrv02yxxqx7isd5hhlp-apple-framework-ColorSync-11.0.0/Library/Frameworks
	/nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
	/nix/store/dq1mi9v66pc0pakd3g2dw52pg7s7bj0w-apple-framework-CoreGraphics-11.0.0/Library/Frameworks
	/nix/store/javci47q5i4qjrnhxnachmq0dsmggpj8-apple-framework-IOKit-11.0.0/Library/Frameworks
	/nix/store/ccp42jqarrd80sx1v9sawbzfff6j3nyb-apple-framework-SystemConfiguration-11.0.0/Library/Frameworks
	/nix/store/pad502s2wr9i9mr7hi8vcz559g17skbp-apple-framework-Security-11.0.0/Library/Frameworks
	/nix/store/3jbjcq22nc9kf5k4nly1g6yzcic01b29-apple-framework-CoreServices-11.0.0/Library/Frameworks
	/nix/store/kggf2i6g2fh2ck36p4115ifsyl683m6r-apple-framework-CFNetwork-11.0.0/Library/Frameworks
	/nix/store/1li46qi6ysv8xi1g793pkqrm143j04wi-apple-framework-CoreAudio-11.0.0/Library/Frameworks
	/nix/store/78dlmfby8xfnahqfv2s0sqqrg1mdns3g-apple-framework-CoreAudioTypes-11.0.0/Library/Frameworks
	/nix/store/7bxhgrxmwkgpn8dvpv1dszffgdzk1syz-apple-framework-DiskArbitration-11.0.0/Library/Frameworks
	/nix/store/nnpjzq9apfb0nqgz1a0jjwpnyk5gxijp-apple-framework-NetFS-11.0.0/Library/Frameworks
	/nix/store/vyax3a23c8wfa2bifcv0carwrx479vrn-apple-framework-ServiceManagement-11.0.0/Library/Frameworks
	/nix/store/gwqj7cdi14abcpkwhn1nkmvmm1iv7wqf-apple-framework-CoreText-11.0.0/Library/Frameworks
	/nix/store/g8d8sa67r3xdz20dvqp1j498scffgh3x-apple-framework-ImageIO-11.0.0/Library/Frameworks
	/nix/store/d2ab4fzb4pf6rjkq3x5fn264yp746j7a-apple-framework-AudioToolbox-11.0.0/Library/Frameworks
	/nix/store/g2b5j181pv7xqdwrap2f71hdjmy0lqnj-apple-private-framework-AudioToolboxCore-11.0.0/Library/Frameworks
	/nix/store/dgma98i01lbhki4j9b8rqmblgg9731q8-apple-framework-Carbon-11.0.0/Library/Frameworks
	/nix/store/zdknnck576jxq872q6h71qmbdpbzpmy6-apple-framework-Foundation-11.0.0/Library/Frameworks
	/nix/store/ssna25lc0hr06i2agmz4m21xx1lzwywk-apple-framework-Combine-11.0.0/Library/Frameworks
	/nix/store/lxlpg4dwan442bg5927pzpicjwds5857-apple-framework-QuartzCore-11.0.0/Library/Frameworks
	/nix/store/29cv17vcxab5mhpd5qg5pq4vz99y45b6-apple-framework-CoreImage-11.0.0/Library/Frameworks
	/nix/store/7hglx691nyrda66mxl693v315szw4mcf-apple-framework-CoreVideo-11.0.0/Library/Frameworks
	/nix/store/6xjsddspxq912vrp3kir3bvn7gxjsmi6-apple-framework-IOSurface-11.0.0/Library/Frameworks
	/nix/store/8iy54f83n8i72iw6w5jgg795anib4hz6-apple-framework-Metal-11.0.0/Library/Frameworks
	/nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0/Library/Frameworks
	/nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0/Library/Frameworks
	/nix/store/rc0vb1wicaxr092qj6akpyj2crg9692k-apple-framework-OpenCL-11.0.0/Library/Frameworks
	/nix/store/ipvq1y8w6ayjvprc2kl9h3i3liwf8rcs-apple-framework-CoreMIDI-11.0.0/Library/Frameworks
	/nix/store/y9ph68jw4263395pj5bkpcffzps17ln5-apple-framework-AudioUnit-11.0.0/Library/Frameworks
	/nix/store/zkpr4maxjjimpk045sc1vxam7150l3ac-apple-framework-CloudKit-11.0.0/Library/Frameworks
	/nix/store/hv0i7wzzl0yzsh4ya9r877ac1p6yspg1-apple-framework-CoreLocation-11.0.0/Library/Frameworks
	/nix/store/b9psy1vb2715ww6zs3crclj7fnfpqz5w-apple-framework-CoreData-11.0.0/Library/Frameworks
	/nix/store/qyp3nayr2rpfz4v4x3yar5pg5ggr5g04-apple-private-framework-UIFoundation-11.0.0/Library/Frameworks
	/nix/store/cdnk38zx9qb355cw3zymxk8kxwjrgbhm-apple-framework-Cocoa-11.0.0/Library/Frameworks
	/nix/store/b3dgxjav1pf1g1q90vq374pfcg32f1h6-apple-framework-LDAP-11.0.0/Library/Frameworks
	/nix/store/q2zfirdvkgk7xm8nlbg2rxj2bjyxqcvk-apple-framework-OpenAL-11.0.0/Library/Frameworks
	/nix/store/zdbn5dc2rrmw37jzj09xa0p932q6v28g-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
Undefined symbols for architecture arm64:
  "_main", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-----------
Sanity testing C compiler: clang
Is cross compiler: False.
Sanity check compiler command line: clang sanitycheckc.c -o sanitycheckc.exe
Sanity check compile stdout:

-----
Sanity check compile stderr:

-----
C compiler for the host machine: clang (clang 16.0.6 "clang version 16.0.6")
C linker for the host machine: clang ld64 609
-----------
Detecting archiver via: `ar --version` -> 0
stdout:
LLVM (http://llvm.org/):
  LLVM version 16.0.6
  Optimized build.
-----------
-----------
Detecting compiler via: `clang++ --version` -> 0
stdout:
clang version 16.0.6
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/4j9s64zbybwdyfysqcdx6s8h2jzqxkxz-clang-16.0.6/bin
-----------
Running command: -cpp -x c++ -E -dM -
pre-processor extraction using -cpp -x c++ failed, falling back w/o lang
Running command: -E -dM -
-----
-----------
Detecting linker via: `clang++ -Wl,--version` -> 1
stderr:
ld: unknown option: --version
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-----------
-----------
Detecting Apple linker via: `clang++ -Wl,-v` -> 1
stderr:
@(#)PROGRAM:ld  PROJECT:ld64-609
BUILD 00:00:00 Jan  1 1980
configured to support archs: armv6 armv7 armv7s arm64 arm64e arm64_32 i386 x86_64 x86_64h armv6m armv7k armv7m armv7em (tvOS)
Library search paths:
	/nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6/lib
	/nix/store/yy3farvv3kj0rz7d6aa6fsdycqqsc92n-compiler-rt-libc-16.0.6/lib
	/nix/store/pcck47s7xya6igripvvf96id9vc3dyzl-zlib-1.3.1/lib
	/nix/store/4rgrx7b55y1khqpq5zzjlbwadybnrjnh-libobjc-11.0.0/lib
	/nix/store/rzbnnb86x9jpwixq9jnnc05cw2pa3k2f-openldap-2.6.7/lib
	/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/lib
	/nix/store/zdnlaxsrbpizn0v1mdzqkzaliasn4zrg-libSystem-11.0.0/lib
	/nix/store/gdrk5j66izggx5acc9s9vl2q466llmkg-clang-16.0.6-lib/lib
	/nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6/lib
Framework search paths:
	/nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
	/nix/store/5383szlp050b0b82idqpa2cdz1ds62r7-apple-framework-AppKit-11.0.0/Library/Frameworks
	/nix/store/75bw3q7ky1klc3gbl12bz07llw7w86yh-apple-framework-ApplicationServices-11.0.0/Library/Frameworks
	/nix/store/wagah3rq03navkrv02yxxqx7isd5hhlp-apple-framework-ColorSync-11.0.0/Library/Frameworks
	/nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
	/nix/store/dq1mi9v66pc0pakd3g2dw52pg7s7bj0w-apple-framework-CoreGraphics-11.0.0/Library/Frameworks
	/nix/store/javci47q5i4qjrnhxnachmq0dsmggpj8-apple-framework-IOKit-11.0.0/Library/Frameworks
	/nix/store/ccp42jqarrd80sx1v9sawbzfff6j3nyb-apple-framework-SystemConfiguration-11.0.0/Library/Frameworks
	/nix/store/pad502s2wr9i9mr7hi8vcz559g17skbp-apple-framework-Security-11.0.0/Library/Frameworks
	/nix/store/3jbjcq22nc9kf5k4nly1g6yzcic01b29-apple-framework-CoreServices-11.0.0/Library/Frameworks
	/nix/store/kggf2i6g2fh2ck36p4115ifsyl683m6r-apple-framework-CFNetwork-11.0.0/Library/Frameworks
	/nix/store/1li46qi6ysv8xi1g793pkqrm143j04wi-apple-framework-CoreAudio-11.0.0/Library/Frameworks
	/nix/store/78dlmfby8xfnahqfv2s0sqqrg1mdns3g-apple-framework-CoreAudioTypes-11.0.0/Library/Frameworks
	/nix/store/7bxhgrxmwkgpn8dvpv1dszffgdzk1syz-apple-framework-DiskArbitration-11.0.0/Library/Frameworks
	/nix/store/nnpjzq9apfb0nqgz1a0jjwpnyk5gxijp-apple-framework-NetFS-11.0.0/Library/Frameworks
	/nix/store/vyax3a23c8wfa2bifcv0carwrx479vrn-apple-framework-ServiceManagement-11.0.0/Library/Frameworks
	/nix/store/gwqj7cdi14abcpkwhn1nkmvmm1iv7wqf-apple-framework-CoreText-11.0.0/Library/Frameworks
	/nix/store/g8d8sa67r3xdz20dvqp1j498scffgh3x-apple-framework-ImageIO-11.0.0/Library/Frameworks
	/nix/store/d2ab4fzb4pf6rjkq3x5fn264yp746j7a-apple-framework-AudioToolbox-11.0.0/Library/Frameworks
	/nix/store/g2b5j181pv7xqdwrap2f71hdjmy0lqnj-apple-private-framework-AudioToolboxCore-11.0.0/Library/Frameworks
	/nix/store/dgma98i01lbhki4j9b8rqmblgg9731q8-apple-framework-Carbon-11.0.0/Library/Frameworks
	/nix/store/zdknnck576jxq872q6h71qmbdpbzpmy6-apple-framework-Foundation-11.0.0/Library/Frameworks
	/nix/store/ssna25lc0hr06i2agmz4m21xx1lzwywk-apple-framework-Combine-11.0.0/Library/Frameworks
	/nix/store/lxlpg4dwan442bg5927pzpicjwds5857-apple-framework-QuartzCore-11.0.0/Library/Frameworks
	/nix/store/29cv17vcxab5mhpd5qg5pq4vz99y45b6-apple-framework-CoreImage-11.0.0/Library/Frameworks
	/nix/store/7hglx691nyrda66mxl693v315szw4mcf-apple-framework-CoreVideo-11.0.0/Library/Frameworks
	/nix/store/6xjsddspxq912vrp3kir3bvn7gxjsmi6-apple-framework-IOSurface-11.0.0/Library/Frameworks
	/nix/store/8iy54f83n8i72iw6w5jgg795anib4hz6-apple-framework-Metal-11.0.0/Library/Frameworks
	/nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0/Library/Frameworks
	/nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0/Library/Frameworks
	/nix/store/rc0vb1wicaxr092qj6akpyj2crg9692k-apple-framework-OpenCL-11.0.0/Library/Frameworks
	/nix/store/ipvq1y8w6ayjvprc2kl9h3i3liwf8rcs-apple-framework-CoreMIDI-11.0.0/Library/Frameworks
	/nix/store/y9ph68jw4263395pj5bkpcffzps17ln5-apple-framework-AudioUnit-11.0.0/Library/Frameworks
	/nix/store/zkpr4maxjjimpk045sc1vxam7150l3ac-apple-framework-CloudKit-11.0.0/Library/Frameworks
	/nix/store/hv0i7wzzl0yzsh4ya9r877ac1p6yspg1-apple-framework-CoreLocation-11.0.0/Library/Frameworks
	/nix/store/b9psy1vb2715ww6zs3crclj7fnfpqz5w-apple-framework-CoreData-11.0.0/Library/Frameworks
	/nix/store/qyp3nayr2rpfz4v4x3yar5pg5ggr5g04-apple-private-framework-UIFoundation-11.0.0/Library/Frameworks
	/nix/store/cdnk38zx9qb355cw3zymxk8kxwjrgbhm-apple-framework-Cocoa-11.0.0/Library/Frameworks
	/nix/store/b3dgxjav1pf1g1q90vq374pfcg32f1h6-apple-framework-LDAP-11.0.0/Library/Frameworks
	/nix/store/q2zfirdvkgk7xm8nlbg2rxj2bjyxqcvk-apple-framework-OpenAL-11.0.0/Library/Frameworks
	/nix/store/zdbn5dc2rrmw37jzj09xa0p932q6v28g-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
Undefined symbols for architecture arm64:
  "_main", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-----------
Sanity testing C++ compiler: clang++
Is cross compiler: False.
Sanity check compiler command line: clang++ sanitycheckcpp.cc -o sanitycheckcpp.exe
Sanity check compile stdout:

-----
Sanity check compile stderr:

-----
C++ compiler for the host machine: clang++ (clang 16.0.6 "clang version 16.0.6")
C++ linker for the host machine: clang++ ld64 609
-----------
Detecting compiler via: `clang --version` -> 0
stdout:
clang version 16.0.6
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/4j9s64zbybwdyfysqcdx6s8h2jzqxkxz-clang-16.0.6/bin
-----------
Running command: -cpp -x c -E -dM -
pre-processor extraction using -cpp -x c failed, falling back w/o lang
Running command: -E -dM -
-----
-----------
Detecting linker via: `clang -Wl,--version` -> 1
stderr:
ld: unknown option: --version
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-----------
-----------
Detecting Apple linker via: `clang -Wl,-v` -> 1
stderr:
@(#)PROGRAM:ld  PROJECT:ld64-609
BUILD 00:00:00 Jan  1 1980
configured to support archs: armv6 armv7 armv7s arm64 arm64e arm64_32 i386 x86_64 x86_64h armv6m armv7k armv7m armv7em (tvOS)
Library search paths:
	/nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6/lib
	/nix/store/yy3farvv3kj0rz7d6aa6fsdycqqsc92n-compiler-rt-libc-16.0.6/lib
	/nix/store/pcck47s7xya6igripvvf96id9vc3dyzl-zlib-1.3.1/lib
	/nix/store/4rgrx7b55y1khqpq5zzjlbwadybnrjnh-libobjc-11.0.0/lib
	/nix/store/rzbnnb86x9jpwixq9jnnc05cw2pa3k2f-openldap-2.6.7/lib
	/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/lib
	/nix/store/zdnlaxsrbpizn0v1mdzqkzaliasn4zrg-libSystem-11.0.0/lib
	/nix/store/gdrk5j66izggx5acc9s9vl2q466llmkg-clang-16.0.6-lib/lib
	/nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6/lib
Framework search paths:
	/nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
	/nix/store/5383szlp050b0b82idqpa2cdz1ds62r7-apple-framework-AppKit-11.0.0/Library/Frameworks
	/nix/store/75bw3q7ky1klc3gbl12bz07llw7w86yh-apple-framework-ApplicationServices-11.0.0/Library/Frameworks
	/nix/store/wagah3rq03navkrv02yxxqx7isd5hhlp-apple-framework-ColorSync-11.0.0/Library/Frameworks
	/nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
	/nix/store/dq1mi9v66pc0pakd3g2dw52pg7s7bj0w-apple-framework-CoreGraphics-11.0.0/Library/Frameworks
	/nix/store/javci47q5i4qjrnhxnachmq0dsmggpj8-apple-framework-IOKit-11.0.0/Library/Frameworks
	/nix/store/ccp42jqarrd80sx1v9sawbzfff6j3nyb-apple-framework-SystemConfiguration-11.0.0/Library/Frameworks
	/nix/store/pad502s2wr9i9mr7hi8vcz559g17skbp-apple-framework-Security-11.0.0/Library/Frameworks
	/nix/store/3jbjcq22nc9kf5k4nly1g6yzcic01b29-apple-framework-CoreServices-11.0.0/Library/Frameworks
	/nix/store/kggf2i6g2fh2ck36p4115ifsyl683m6r-apple-framework-CFNetwork-11.0.0/Library/Frameworks
	/nix/store/1li46qi6ysv8xi1g793pkqrm143j04wi-apple-framework-CoreAudio-11.0.0/Library/Frameworks
	/nix/store/78dlmfby8xfnahqfv2s0sqqrg1mdns3g-apple-framework-CoreAudioTypes-11.0.0/Library/Frameworks
	/nix/store/7bxhgrxmwkgpn8dvpv1dszffgdzk1syz-apple-framework-DiskArbitration-11.0.0/Library/Frameworks
	/nix/store/nnpjzq9apfb0nqgz1a0jjwpnyk5gxijp-apple-framework-NetFS-11.0.0/Library/Frameworks
	/nix/store/vyax3a23c8wfa2bifcv0carwrx479vrn-apple-framework-ServiceManagement-11.0.0/Library/Frameworks
	/nix/store/gwqj7cdi14abcpkwhn1nkmvmm1iv7wqf-apple-framework-CoreText-11.0.0/Library/Frameworks
	/nix/store/g8d8sa67r3xdz20dvqp1j498scffgh3x-apple-framework-ImageIO-11.0.0/Library/Frameworks
	/nix/store/d2ab4fzb4pf6rjkq3x5fn264yp746j7a-apple-framework-AudioToolbox-11.0.0/Library/Frameworks
	/nix/store/g2b5j181pv7xqdwrap2f71hdjmy0lqnj-apple-private-framework-AudioToolboxCore-11.0.0/Library/Frameworks
	/nix/store/dgma98i01lbhki4j9b8rqmblgg9731q8-apple-framework-Carbon-11.0.0/Library/Frameworks
	/nix/store/zdknnck576jxq872q6h71qmbdpbzpmy6-apple-framework-Foundation-11.0.0/Library/Frameworks
	/nix/store/ssna25lc0hr06i2agmz4m21xx1lzwywk-apple-framework-Combine-11.0.0/Library/Frameworks
	/nix/store/lxlpg4dwan442bg5927pzpicjwds5857-apple-framework-QuartzCore-11.0.0/Library/Frameworks
	/nix/store/29cv17vcxab5mhpd5qg5pq4vz99y45b6-apple-framework-CoreImage-11.0.0/Library/Frameworks
	/nix/store/7hglx691nyrda66mxl693v315szw4mcf-apple-framework-CoreVideo-11.0.0/Library/Frameworks
	/nix/store/6xjsddspxq912vrp3kir3bvn7gxjsmi6-apple-framework-IOSurface-11.0.0/Library/Frameworks
	/nix/store/8iy54f83n8i72iw6w5jgg795anib4hz6-apple-framework-Metal-11.0.0/Library/Frameworks
	/nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0/Library/Frameworks
	/nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0/Library/Frameworks
	/nix/store/rc0vb1wicaxr092qj6akpyj2crg9692k-apple-framework-OpenCL-11.0.0/Library/Frameworks
	/nix/store/ipvq1y8w6ayjvprc2kl9h3i3liwf8rcs-apple-framework-CoreMIDI-11.0.0/Library/Frameworks
	/nix/store/y9ph68jw4263395pj5bkpcffzps17ln5-apple-framework-AudioUnit-11.0.0/Library/Frameworks
	/nix/store/zkpr4maxjjimpk045sc1vxam7150l3ac-apple-framework-CloudKit-11.0.0/Library/Frameworks
	/nix/store/hv0i7wzzl0yzsh4ya9r877ac1p6yspg1-apple-framework-CoreLocation-11.0.0/Library/Frameworks
	/nix/store/b9psy1vb2715ww6zs3crclj7fnfpqz5w-apple-framework-CoreData-11.0.0/Library/Frameworks
	/nix/store/qyp3nayr2rpfz4v4x3yar5pg5ggr5g04-apple-private-framework-UIFoundation-11.0.0/Library/Frameworks
	/nix/store/cdnk38zx9qb355cw3zymxk8kxwjrgbhm-apple-framework-Cocoa-11.0.0/Library/Frameworks
	/nix/store/b3dgxjav1pf1g1q90vq374pfcg32f1h6-apple-framework-LDAP-11.0.0/Library/Frameworks
	/nix/store/q2zfirdvkgk7xm8nlbg2rxj2bjyxqcvk-apple-framework-OpenAL-11.0.0/Library/Frameworks
	/nix/store/zdbn5dc2rrmw37jzj09xa0p932q6v28g-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
Undefined symbols for architecture arm64:
  "_main", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-----------
Sanity testing C compiler: clang
Is cross compiler: False.
Sanity check compiler command line: clang sanitycheckc.c -o sanitycheckc.exe
Sanity check compile stdout:

-----
Sanity check compile stderr:

-----
Running test binary command:  '/private/tmp/nix-build-meson-1.5.0.drv-1/source/b d01bff197e/meson-private/sanitycheckc.exe'
C compiler for the build machine: clang (clang 16.0.6 "clang version 16.0.6")
C linker for the build machine: clang ld64 609
-----------
Detecting archiver via: `ar --version` -> 0
stdout:
LLVM (http://llvm.org/):
  LLVM version 16.0.6
  Optimized build.
-----------
-----------
Detecting compiler via: `clang++ --version` -> 0
stdout:
clang version 16.0.6
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/4j9s64zbybwdyfysqcdx6s8h2jzqxkxz-clang-16.0.6/bin
-----------
Running command: -cpp -x c++ -E -dM -
pre-processor extraction using -cpp -x c++ failed, falling back w/o lang
Running command: -E -dM -
-----
-----------
Detecting linker via: `clang++ -Wl,--version` -> 1
stderr:
ld: unknown option: --version
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-----------
-----------
Detecting Apple linker via: `clang++ -Wl,-v` -> 1
stderr:
@(#)PROGRAM:ld  PROJECT:ld64-609
BUILD 00:00:00 Jan  1 1980
configured to support archs: armv6 armv7 armv7s arm64 arm64e arm64_32 i386 x86_64 x86_64h armv6m armv7k armv7m armv7em (tvOS)
Library search paths:
	/nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6/lib
	/nix/store/yy3farvv3kj0rz7d6aa6fsdycqqsc92n-compiler-rt-libc-16.0.6/lib
	/nix/store/pcck47s7xya6igripvvf96id9vc3dyzl-zlib-1.3.1/lib
	/nix/store/4rgrx7b55y1khqpq5zzjlbwadybnrjnh-libobjc-11.0.0/lib
	/nix/store/rzbnnb86x9jpwixq9jnnc05cw2pa3k2f-openldap-2.6.7/lib
	/nix/store/d7mh013kl47ab2iay37yjzpnca5sqa1r-python3-3.12.4/lib
	/nix/store/zdnlaxsrbpizn0v1mdzqkzaliasn4zrg-libSystem-11.0.0/lib
	/nix/store/gdrk5j66izggx5acc9s9vl2q466llmkg-clang-16.0.6-lib/lib
	/nix/store/wlyxi5yrp93hlhqaaf5s27afprb2mycm-libcxx-16.0.6/lib
Framework search paths:
	/nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
	/nix/store/5383szlp050b0b82idqpa2cdz1ds62r7-apple-framework-AppKit-11.0.0/Library/Frameworks
	/nix/store/75bw3q7ky1klc3gbl12bz07llw7w86yh-apple-framework-ApplicationServices-11.0.0/Library/Frameworks
	/nix/store/wagah3rq03navkrv02yxxqx7isd5hhlp-apple-framework-ColorSync-11.0.0/Library/Frameworks
	/nix/store/2yb5mjfp73lsvynlnlxgvnd22bi3zxh2-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
	/nix/store/dq1mi9v66pc0pakd3g2dw52pg7s7bj0w-apple-framework-CoreGraphics-11.0.0/Library/Frameworks
	/nix/store/javci47q5i4qjrnhxnachmq0dsmggpj8-apple-framework-IOKit-11.0.0/Library/Frameworks
	/nix/store/ccp42jqarrd80sx1v9sawbzfff6j3nyb-apple-framework-SystemConfiguration-11.0.0/Library/Frameworks
	/nix/store/pad502s2wr9i9mr7hi8vcz559g17skbp-apple-framework-Security-11.0.0/Library/Frameworks
	/nix/store/3jbjcq22nc9kf5k4nly1g6yzcic01b29-apple-framework-CoreServices-11.0.0/Library/Frameworks
	/nix/store/kggf2i6g2fh2ck36p4115ifsyl683m6r-apple-framework-CFNetwork-11.0.0/Library/Frameworks
	/nix/store/1li46qi6ysv8xi1g793pkqrm143j04wi-apple-framework-CoreAudio-11.0.0/Library/Frameworks
	/nix/store/78dlmfby8xfnahqfv2s0sqqrg1mdns3g-apple-framework-CoreAudioTypes-11.0.0/Library/Frameworks
	/nix/store/7bxhgrxmwkgpn8dvpv1dszffgdzk1syz-apple-framework-DiskArbitration-11.0.0/Library/Frameworks
	/nix/store/nnpjzq9apfb0nqgz1a0jjwpnyk5gxijp-apple-framework-NetFS-11.0.0/Library/Frameworks
	/nix/store/vyax3a23c8wfa2bifcv0carwrx479vrn-apple-framework-ServiceManagement-11.0.0/Library/Frameworks
	/nix/store/gwqj7cdi14abcpkwhn1nkmvmm1iv7wqf-apple-framework-CoreText-11.0.0/Library/Frameworks
	/nix/store/g8d8sa67r3xdz20dvqp1j498scffgh3x-apple-framework-ImageIO-11.0.0/Library/Frameworks
	/nix/store/d2ab4fzb4pf6rjkq3x5fn264yp746j7a-apple-framework-AudioToolbox-11.0.0/Library/Frameworks
	/nix/store/g2b5j181pv7xqdwrap2f71hdjmy0lqnj-apple-private-framework-AudioToolboxCore-11.0.0/Library/Frameworks
	/nix/store/dgma98i01lbhki4j9b8rqmblgg9731q8-apple-framework-Carbon-11.0.0/Library/Frameworks
	/nix/store/zdknnck576jxq872q6h71qmbdpbzpmy6-apple-framework-Foundation-11.0.0/Library/Frameworks
	/nix/store/ssna25lc0hr06i2agmz4m21xx1lzwywk-apple-framework-Combine-11.0.0/Library/Frameworks
	/nix/store/lxlpg4dwan442bg5927pzpicjwds5857-apple-framework-QuartzCore-11.0.0/Library/Frameworks
	/nix/store/29cv17vcxab5mhpd5qg5pq4vz99y45b6-apple-framework-CoreImage-11.0.0/Library/Frameworks
	/nix/store/7hglx691nyrda66mxl693v315szw4mcf-apple-framework-CoreVideo-11.0.0/Library/Frameworks
	/nix/store/6xjsddspxq912vrp3kir3bvn7gxjsmi6-apple-framework-IOSurface-11.0.0/Library/Frameworks
	/nix/store/8iy54f83n8i72iw6w5jgg795anib4hz6-apple-framework-Metal-11.0.0/Library/Frameworks
	/nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0/Library/Frameworks
	/nix/store/klr7ffh8hkwql1q7py0cv8l9p02kw50z-apple-framework-OpenGL-11.0.0/Library/Frameworks
	/nix/store/rc0vb1wicaxr092qj6akpyj2crg9692k-apple-framework-OpenCL-11.0.0/Library/Frameworks
	/nix/store/ipvq1y8w6ayjvprc2kl9h3i3liwf8rcs-apple-framework-CoreMIDI-11.0.0/Library/Frameworks
	/nix/store/y9ph68jw4263395pj5bkpcffzps17ln5-apple-framework-AudioUnit-11.0.0/Library/Frameworks
	/nix/store/zkpr4maxjjimpk045sc1vxam7150l3ac-apple-framework-CloudKit-11.0.0/Library/Frameworks
	/nix/store/hv0i7wzzl0yzsh4ya9r877ac1p6yspg1-apple-framework-CoreLocation-11.0.0/Library/Frameworks
	/nix/store/b9psy1vb2715ww6zs3crclj7fnfpqz5w-apple-framework-CoreData-11.0.0/Library/Frameworks
	/nix/store/qyp3nayr2rpfz4v4x3yar5pg5ggr5g04-apple-private-framework-UIFoundation-11.0.0/Library/Frameworks
	/nix/store/cdnk38zx9qb355cw3zymxk8kxwjrgbhm-apple-framework-Cocoa-11.0.0/Library/Frameworks
	/nix/store/b3dgxjav1pf1g1q90vq374pfcg32f1h6-apple-framework-LDAP-11.0.0/Library/Frameworks
	/nix/store/q2zfirdvkgk7xm8nlbg2rxj2bjyxqcvk-apple-framework-OpenAL-11.0.0/Library/Frameworks
	/nix/store/zdbn5dc2rrmw37jzj09xa0p932q6v28g-apple-framework-CoreFoundation-11.0.0/Library/Frameworks
Undefined symbols for architecture arm64:
  "_main", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
-----------
Sanity testing C++ compiler: clang++
Is cross compiler: False.
Sanity check compiler command line: clang++ sanitycheckcpp.cc -o sanitycheckcpp.exe
Sanity check compile stdout:

-----
Sanity check compile stderr:

-----
Running test binary command:  '/private/tmp/nix-build-meson-1.5.0.drv-1/source/b d01bff197e/meson-private/sanitycheckcpp.exe'
C++ compiler for the build machine: clang++ (clang 16.0.6 "clang version 16.0.6")
C++ linker for the build machine: clang++ ld64 609
Build machine cpu family: aarch64
Build machine cpu: aarch64
Host machine cpu family: aarch64
Host machine cpu: aarch64
Target machine cpu family: aarch64
Target machine cpu: aarch64
CMake binary for host machine is cached as not found
Dependency lookup for OpenAL with method 'cmake' failed: CMake binary for machine host machine not found. Giving up.
Run-time dependency openal found: NO 

test cases/osx/9 framework recasting/meson.build:3:4: ERROR: Dependency lookup for OpenAL with method 'cmake' failed: CMake binary for machine host machine not found. Giving up.


 

Traceback (most recent call last):
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/run_tests.py", line 304, in run_configure_inprocess
    returncode = mesonmain.run(commandlist, get_meson_script())
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/mesonmain.py", line 279, in run
    return CommandLineParser().run(args)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/mesonmain.py", line 190, in run
    return errorhandler(e, command)
           ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/mesonmain.py", line 31, in errorhandler
    raise e
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/mesonmain.py", line 188, in run
    return options.run_func(options)
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/msetup.py", line 364, in run
    app.generate()
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/msetup.py", line 187, in generate
    return self._generate(env, capture, vslite_ctx)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/msetup.py", line 226, in _generate
    intr.run()
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreter/interpreter.py", line 3032, in run
    super().run()
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 169, in run
    self.evaluate_codeblock(self.ast, start=1)
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 195, in evaluate_codeblock
    raise e
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 187, in evaluate_codeblock
    self.evaluate_statement(cur)
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 205, in evaluate_statement
    self.assignment(cur)
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 642, in assignment
    value = self.evaluate_statement(node.value)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 201, in evaluate_statement
    return self.function_call(cur)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/interpreterbase.py", line 528, in function_call
    res = func(node, func_args, kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 799, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 799, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 799, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  [Previous line repeated 4 more times]
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 98, in wrapped
    ret = f(*wrapped_args, **wrapped_kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 116, in wrapped
    return f(*wrapped_args, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 250, in wrapper
    return f(*nargs, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreterbase/decorators.py", line 569, in wrapper
    return f(*wrapped_args, **wrapped_kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreter/interpreter.py", line 1809, in func_dependency
    d = df.lookup(kwargs)
        ^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreter/dependencyfallbacks.py", line 354, in lookup
    dep = func(kwargs, func_args, func_kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/interpreter/dependencyfallbacks.py", line 87, in _do_dependency
    dep = dependencies.find_external_dependency(name, self.environment, kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/dependencies/detect.py", line 161, in find_external_dependency
    raise pkg_exc[0]
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/dependencies/detect.py", line 114, in find_external_dependency
    d = c()
        ^^^
  File "/private/tmp/nix-build-meson-1.5.0.drv-1/source/mesonbuild/dependencies/cmake.py", line 112, in __init__
    raise DependencyException(msg)
mesonbuild.dependencies.base.DependencyException: Dependency lookup for OpenAL with method 'cmake' failed: CMake binary for machine host machine not found. Giving up.
 


Total passed tests:  [1;32m455[0m
Total failed tests:  [1;31m2[0m
Total skipped tests: [1;33m95[0m

All failures:
  -> common: [1m184 openmp[0m
  -> osx: [1m9 framework recasting[0m
```
