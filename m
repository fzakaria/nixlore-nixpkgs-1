From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nodejs: remove references to build dependencies"
Date: Wed, 28 Feb 2024 22:14:14 +0000
Message-ID: <292101.r1907531390@nixpkgs.nixlore.dev>
In-Reply-To: <292101@nixpkgs.nixlore.dev>
References: <292101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292101#pullrequestreview-1907531390
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Prior to this patch, I saw these failures on staging:

```
error: builder for '/nix/store/xpsq4flilmjbrz4xdkv0vlq587912iz0-element-web-1.11.58.drv' failed with exit code 127;
       last 7 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/sn8yn40k76s455all6ipb926rjr1hzsx-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > /nix/store/dsm67hxsmzkjnd8wmdhgd5gdhhmjgyih-prefetch-yarn-deps/bin/fixup-yarn-lock: line 2: /nix/store/dsm67hxsmzkjnd8wmdhgd5gdhhmjgyih-prefetch-yarn-deps/libexec/fixup.js: cannot execute: required file not found
       For full logs, run 'nix log /nix/store/xpsq4flilmjbrz4xdkv0vlq587912iz0-element-web-1.11.58.drv'.
error: builder for '/nix/store/r3gcgpgmq19sl5scxqnlby8wzmmrb9hd-keytar-7.9.0.drv' failed with exit code 127;
       last 8 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/0gni1qwjgk9ag116i0cqw46a80rg2577-source
       > source root is source
       > Running phase: patchPhase
       > Executing npmConfigHook
       > Configuring npm
       > Validating consistency between /build/source/package-lock.json and /nix/store/0f0f5wq5xiqsphzl9nq3basbznpc4plh-npm-deps/package-lock.json
       > /nix/store/cz6cybfgvkzg85ljg7qi91izbfpv6kqg-npm-config-hook/nix-support/setup-hook: line 84: /nix/store/ip600n5nk8k1j8kkjwbh35qqg4frkwri-nodejs-20.11.1/bin/npm: cannot execute: required file not found
       For full logs, run 'nix log /nix/store/r3gcgpgmq19sl5scxqnlby8wzmmrb9hd-keytar-7.9.0.drv'.
error: builder for '/nix/store/pd0c4dc83vl81kl3s49drmcmqzcabls4-electron-asar-modules-3.2.4.drv' failed with exit code 127;
       last 5 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > /nix/store/h27n07aqli4p5fhmh614100siah1xk1d-stdenv-linux/setup: line 1586: /nix/store/6vqxngqycjhmiba7164cz9ak6i54vra3-yarn-1.22.19/bin/yarn: cannot execute: required file not found
       For full logs, run 'nix log /nix/store/pd0c4dc83vl81kl3s49drmcmqzcabls4-electron-asar-modules-3.2.4.drv'.
error: builder for '/nix/store/l3xc8k4ln2lh1mpnv6zayrx6h03wvxaw-seshat-node-2.3.3.drv' failed with exit code 127;
       last 10 log lines:
       > unpacking source archive /nix/store/ymb3zma6773i2czi8876rgxdilrjcqpv-seshat-node-2.3.3-vendor.tar.gz
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/seshat-node/native/Cargo.lock and /build/seshat-node-2.3.3-vendor.tar.gz/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > /nix/store/h27n07aqli4p5fhmh614100siah1xk1d-stdenv-linux/setup: line 1583: /nix/store/6vqxngqycjhmiba7164cz9ak6i54vra3-yarn-1.22.19/bin/yarn: cannot execute: required file not found
       For full logs, run 'nix log /nix/store/l3xc8k4ln2lh1mpnv6zayrx6h03wvxaw-seshat-node-2.3.3.drv'.
error: builder for '/nix/store/a1hpqyfy08ipq3bj02vm15p59anlfri4-firefox-unwrapped-123.0.drv' failed with exit code 1;
       last 10 log lines:
       >  0:06.77(B            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^(B(B
       >  0:06.77(B   File "/nix/store/76ds9jyiimz60vqyqssjblr6bkfbim5l-python3-3.11.8/lib/python3.11/subprocess.py", line 548, in run(B(B
       >  0:06.77(B     with Popen(*popenargs, **kwargs) as process:(B(B
       >  0:06.77(B          ^^^^^^^^^^^^^^^^^^^^^^^^^^^(B(B
       >  0:06.77(B   File "/nix/store/76ds9jyiimz60vqyqssjblr6bkfbim5l-python3-3.11.8/lib/python3.11/subprocess.py", line 1026, in __init__(B(B
       >  0:06.77(B     self._execute_child(args, executable, preexec_fn, close_fds,(B(B
       >  0:06.77(B   File "/nix/store/76ds9jyiimz60vqyqssjblr6bkfbim5l-python3-3.11.8/lib/python3.11/subprocess.py", line 1953, in _execute_child(B(B
       >  0:06.77(B     raise child_exception_type(errno_num, err_msg, err_filename)(B(B
       >  0:06.77(B FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/ip600n5nk8k1j8kkjwbh35qqg4frkwri-nodejs-20.11.1/bin/node'(B(B
       > *** Fix above errors and then restart with "./mach build"
       For full logs, run 'nix log /nix/store/a1hpqyfy08ipq3bj02vm15p59anlfri4-firefox-unwrapped-123.0.drv'.
error: builder for '/nix/store/07ha6s415mdmxiw067apxfn6fpy6b3wg-electron-unwrapped-28.2.2.drv' failed with exit code 127;
       last 10 log lines:
       > patching file third_party/angle/BUILD.gn
       > Hunk #1 succeeded at 588 (offset 99 lines).
       > Hunk #2 succeeded at 1183 (offset 104 lines).
       > patching file third_party/angle/src/third_party/volk/BUILD.gn
       > applying patch /nix/store/838ngmr2y2bplcvkjvgjn1gdjhyayqmg-chromium-120-llvm-17.patch
       > patching file build/config/compiler/BUILD.gn
       > applying patch /nix/store/cdzsrjbhi7h3dfis0jnb52kj1cva7qk2-b9bef8e9555645fc91fab705bec697214a39dbc1.patch
       > patching file build/config/linux/atspi2/BUILD.gn
       > /nix/store/8vz0a5bspisz76xj4qh3jr2wb3cj6kai-stdenv-linux/setup: line 154: /nix/store/6vqxngqycjhmiba7164cz9ak6i54vra3-yarn-1.22.19/bin/yarn: cannot execute: required file not found
       > /nix/store/8vz0a5bspisz76xj4qh3jr2wb3cj6kai-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/07ha6s415mdmxiw067apxfn6fpy6b3wg-electron-unwrapped-28.2.2.drv'.
```

With this PR, it all builds.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
