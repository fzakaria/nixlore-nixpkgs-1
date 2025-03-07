From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add darwin support and do minor refactor
Date: Fri, 07 Mar 2025 23:04:47 +0000
Message-ID: <369559.c2707675475@nixpkgs.nixlore.dev>
In-Reply-To: <369559@nixpkgs.nixlore.dev>
References: <369559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369559#issuecomment-2707675475
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`doCheck = true;` seems not works on aarch64-darwin.
```
Executing cargoCheckHook
~/source/apps/desktop/desktop_native ~/source
cargoCheckHook flags: -j 12 --profile release --target aarch64-apple-darwin --offline -- --skip=password::password::tests::test --skip=clipboard::tests::test_write_read
...
error: linking with `/nix/store/0jd4fjnnrfz0dfxbc5lgfyxjfay73i77-clang-wrapper-19.1.7/bin/cc` failed: exit status: 1
  |
  = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET -u XROS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/0yqscqxyw0772804k8hwd0vqk8idk3pn-cargo-1.84.1/bin:/nix/store/h67qb8yrnfja706ch9f2yfq1i0bz4mn1-jq-1.7.1-bin/bin:/nix/store/vzjfcjm9hx3w7qpys4sqb4jz5q6zfcq7-napi-rs-cli-2.17.0/bin:/nix/store/x1wigzf0ag4ll8aalq7ka05r93ai6isx-pkg-config-wrapper-0.29.2/bin:/nix/store/3zq2g5clmp6004hciqzrq9zjapi6wlqp-rustc-wrapper-1.84.1/bin:/nix/store/lk8lil0krarzimw2x4kisqizfm76qc7q-xcbuild-0.1.1-unstable-2019-11-20/bin:/nix/store/w00068g3q1hhzwawqwxxgvf6z2h8qr60-nodejs-20.18.3/bin:/nix/store/wwqdmdr2f5wrjnsjs64bny8df471rh9b-python3-3.12.9/bin:/nix/store/8540flazsp8vjvfl40qd7p44mkkidpda-cctools-1010.6/bin:/nix/store/prpzadksziwxb1w7x9y57iqnai22ybbx-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/21bapwhx6ipa5d5sg7wjhh6yhah7sxk6-clang-wrapper-18.1.8/bin:/nix/store/s9r65x4ab1g51gir75pbjwv7g0s458y9-clang-18.1.8/bin:/nix/store/fc3m1n18s3a5rs4fffaqhiykvdx7s32n-coreutils-9.6/bin:/nix/store/m3gmx1n8ahi4ya6g65xxbn7wrfaha34p-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/7y0vlsf6l8lr3vjsbrirqrsbx4mwqiwf-cctools-binutils-darwin-1010.6/bin:/nix/store/fc3m1n18s3a5rs4fffaqhiykvdx7s32n-coreutils-9.6/bin:/nix/store/c15yf86kbhsms01nylmfrwqczks5jgpq-findutils-4.10.0/bin:/nix/store/p6b6jmbwx1khdalzfq3llq5lxwpdj5sd-diffutils-3.10/bin:/nix/store/9kycqy5a6dcg236ahyl5n9g4ffq9hr5m-gnused-4.9/bin:/nix/store/0hyrbiwq9v43bpd9qmysscjynz7jl3s0-gnugrep-3.11/bin:/nix/store/qrwd1gm74raf808mgxf7q64lcrcrd00k-gawk-5.3.1/bin:/nix/store/20p718g1snq888pm73xhgjc9wx9pdfad-gnutar-1.35/bin:/nix/store/yma338pjwzvfic09qrg21rappjbd2a5h-gzip-1.13/bin:/nix/store/2wdyvqj4fg13rzm3cjmvqnhn1h4n5rm4-bzip2-1.0.8-bin/bin:/nix/store/27xhi94aggy63f3dcf349cln833hjkd8-gnumake-4.4.1/bin:/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin:/nix/store/8f3i51k7g7gpq8d5ccxlsw3nz1k5fjyj-patch-2.7.6/bin:/nix/store/6h0ikxcgrcf81zrris7v4bidsw0763qz-xz-5.6.4-bin/bin:/nix/store/sqpjj3a0390ll3vacdjlybkikh135gz4-file-5.46/bin" VSLANG="1033" ZERO_AR_DATE="1" "/nix/store/0jd4fjnnrfz0dfxbc5lgfyxjfay73i77-clang-wrapper-19.1.7/bin/cc" "/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/rustcf0A7Rc/symbols.o" "/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/aarch64-apple-darwin/release/deps/desktop_objc-5e13cc47723e30a2.desktop_objc.961691382f7ab6b9-cgu.0.rcgu.o" "/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/aarch64-apple-darwin/release/deps/desktop_objc-5e13cc47723e30a2.desktop_objc.961691382f7ab6b9-cgu.1.rcgu.o" "/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/aarch64-apple-darwin/release/deps/desktop_objc-5e13cc47723e30a2.3ho2w2u2rggzjqrwqn5v3mrqm.rcgu.o" "-lautofill" "/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/aarch64-apple-darwin/release/deps/libtokio-34d84eb716e5fb49.rlib" "/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/aarch64-apple-darwin/release/deps/libsocket2-47982b1a785efad3.rlib" "/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/aarch64-apple-darwin/release/deps/libbytes-b1ef04fb77f7e6e0.rlib" "/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/aarch64-apple-darwin/release/deps/libmio-d8d861e4c3148c2c.rlib" "/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/aarch64-apple-darwin/release/deps/liblibc-38d9845ba653112b.rlib" "/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/aarch64-apple-darwin/release/deps/libpin_project_lite-b88d7dc2b7a1f192.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libtest-27e606b09c87d690.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libgetopts-cfa4e9b039a08d9d.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libunicode_width-6878a0c2b7702448.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_std-b48e920dce558ecd.rlib" "/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/aarch64-apple-darwin/release/deps/libanyhow-63b9a1b6c2358843.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libstd-afb2b9341048298c.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libpanic_unwind-7f19f8a69cba9c91.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libobject-b1f3dcfb03f09c02.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libmemchr-c0a6d0fab1364704.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libaddr2line-02ea5c302f9e861d.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libgimli-222d1706a3fdcbde.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/librustc_demangle-49c4231085e602af.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libstd_detect-2e89d0d296e7164b.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libhashbrown-6e8a12d8902263ae.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_alloc-e4f33026b2190017.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libminiz_oxide-3fc4d322f762814d.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libadler-debc69b66180a97e.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libunwind-89a5170fedf2fd0f.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libcfg_if-a13a735b6d66bab9.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/liblibc-e379244e4a0c12b3.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/liballoc-39056a5b315554b9.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_core-1f1b273840a0fe7c.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libcore-0891d2124dabf407.rlib" "/nix/store/c9zqxjs3jayr0lnzs5qzm1kc2s2bkf0p-rustc-1.84.1/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-8ea4f8a7dbd6b3e0.rlib" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=11.3.0" "-L" "/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/aarch64-apple-darwin/release/build/desktop_objc-4270b127bbabb3d4/out" "-o" "/private/tmp/nix-build-bitwarden-desktop-2025.2.0.drv-0/source/apps/desktop/desktop_native/target/aarch64-apple-darwin/release/deps/desktop_objc-5e13cc47723e30a2" "-Wl,-dead_strip" "-nodefaultlibs"
= note: Undefined symbols for architecture arm64:
            "_OBJC_CLASS_$_NSData", referenced from:
                objc-class-ref in libautofill.a(3ac4dc38ca5b12d3-utils.o)
            "_OBJC_CLASS_$_NSDictionary", referenced from:
                objc-class-ref in libautofill.a(3ac4dc38ca5b12d3-interop.o)
            "_OBJC_CLASS_$_NSException", referenced from:
                objc-class-ref in libautofill.a(3ac4dc38ca5b12d3-interop.o)
            "_OBJC_CLASS_$_NSJSONSerialization", referenced from:
                objc-class-ref in libautofill.a(3ac4dc38ca5b12d3-utils.o)
            "_OBJC_CLASS_$_NSString", referenced from:
                objc-class-ref in libautofill.a(3ac4dc38ca5b12d3-interop.o)
                objc-class-ref in libautofill.a(3ac4dc38ca5b12d3-utils.o)
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)


warning: desktop_objc@0.0.0: Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: desktop_objc@0.0.0: Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: desktop_objc@0.0.0: src/native/autofill/commands/sync.m:54:42: warning: 'replaceCredentialIdentityEntries:completion:' is only available on macOS 14.0 or newer [-Wunguarded-availability-new]
warning: desktop_objc@0.0.0:    54 |   [ASCredentialIdentityStore.sharedStore replaceCredentialIdentityEntries:mappedCredentials
warning: desktop_objc@0.0.0:       |                                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
warning: desktop_objc@0.0.0:    55 |     completion:^(__attribute__((unused)) BOOL success, NSError * _Nullable error) {
warning: desktop_objc@0.0.0:       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
warning: desktop_objc@0.0.0:    56 |       if (error) {
warning: desktop_objc@0.0.0:       |       ~~~~~~~~~~~~
warning: desktop_objc@0.0.0:    57 |         return _return(context, _error_er(error));
warning: desktop_objc@0.0.0:       |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
warning: desktop_objc@0.0.0:    58 |       }
warning: desktop_objc@0.0.0:       |       ~
warning: desktop_objc@0.0.0:    59 |
warning: desktop_objc@0.0.0:    60 |       _return(context, _success(@{@"added": @([mappedCredentials count])}));
warning: desktop_objc@0.0.0:       |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
warning: desktop_objc@0.0.0:    61 |     }];
warning: desktop_objc@0.0.0:       |     ~~
warning: desktop_objc@0.0.0: /nix/store/4vd27zgis85hb66m32rh85hbchhzr4yp-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AuthenticationServices.framework/Headers/ASCredentialIdentityStore.h:152:1: note: 'replaceCredentialIdentityEntries:completion:' has been marked as being introduced in macOS 14.0 here, but the deployment target is macOS 11.3.0
warning: desktop_objc@0.0.0:   152 | - (void)replaceCredentialIdentityEntries:(NSArray<id <ASCredentialIdentity>> *)newCredentialIdentities completion:(void (^ _Nullable)(BOOL success, NSError * _Nullable error))completion
warning: desktop_objc@0.0.0:       | ^
warning: desktop_objc@0.0.0: src/native/autofill/commands/sync.m:54:42: note: enclose 'replaceCredentialIdentityEntries:completion:' in an @available check to silence this warning
warning: desktop_objc@0.0.0:    54 |   [ASCredentialIdentityStore.sharedStore replaceCredentialIdentityEntries:mappedCredentials
warning: desktop_objc@0.0.0:       |                                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
warning: desktop_objc@0.0.0:    55 |     completion:^(__attribute__((unused)) BOOL success, NSError * _Nullable error) {
warning: desktop_objc@0.0.0:       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
warning: desktop_objc@0.0.0:    56 |       if (error) {
warning: desktop_objc@0.0.0:       |       ~~~~~~~~~~~~
warning: desktop_objc@0.0.0:    57 |         return _return(context, _error_er(error));
warning: desktop_objc@0.0.0:       |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
warning: desktop_objc@0.0.0:    58 |       }
warning: desktop_objc@0.0.0:       |       ~
warning: desktop_objc@0.0.0:    59 |
warning: desktop_objc@0.0.0:    60 |       _return(context, _success(@{@"added": @([mappedCredentials count])}));
warning: desktop_objc@0.0.0:       |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
warning: desktop_objc@0.0.0:    61 |     }];
warning: desktop_objc@0.0.0:       |     ~~
warning: desktop_objc@0.0.0: 1 warning generated.
warning: desktop_objc@0.0.0: Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: desktop_objc@0.0.0: Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: desktop_objc@0.0.0: Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
warning: desktop_objc@0.0.0: Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
error: could not compile `desktop_objc` (lib test) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
```
