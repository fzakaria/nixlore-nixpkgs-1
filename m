From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Fri, 01 Nov 2024 20:53:04 +0000
Message-ID: <347222.c2452575207@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2452575207
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure:
```shell
zen-browser-unwrapped> 00:20:53 20:51.65 error: could not compile `gkrust` (lib)
zen-browser-unwrapped> 00:20:53 20:51.65 Caused by:
zen-browser-unwrapped> 00:20:53 20:51.65   process didn't exit successfully: `/nix/store/gmjv8rga649fir4avdyvga22h97d2vw1-rustc-wrapper-1.82.0/bin/rustc --crate-name gkrust --edition=2015 toolkit/library/rust/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type staticlib --emit=dep-info,link -C opt-level=3 -C panic=abort -C embed-bitcode=no -Clto --cfg 'feature="mozilla-central-workspace-hack"' --check-cfg 'cfg(docsrs)' --check-cfg 'cfg(feature, values("mozilla-central-workspace-hack"))' -C metadata=e346d6b75e753e21 -C extra-filename=-e346d6b75e753e21 --out-dir /build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/build/source/engine/build/cargo-linker -C strip=debuginfo -L dependency=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/release/deps --extern gkrust_shared=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/x86_64-unknown-linux-gnu/release/deps/libgkrust_shared-f62f7bf285f0dc16.rlib --extern lmdb_sys=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/x86_64-unknown-linux-gnu/release/deps/liblmdb_sys-3c359e94c591922d.rlib --extern mozglue_static=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/x86_64-unknown-linux-gnu/release/deps/libmozglue_static-c68c533228568915.rlib --extern mozilla_central_workspace_hack=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/x86_64-unknown-linux-gnu/release/deps/libmozilla_central_workspace_hack-c1d473f2568da88e.rlib --extern swgl=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/x86_64-unknown-linux-gnu/release/deps/libswgl-281af5df937a438f.rlib -C debuginfo=2 --cap-lints warn -C target-cpu=x86-64-v3 -C target-feature=+sse4.1 -C target-feature=+avx2 -C codegen-units=1 -Clink-args=--icf=safe -Cembed-bitcode=yes -C codegen-units=1 -L native=/nix/store/mpwzncl2rnvybrlcn1m6f3ixs08kj2rm-dbus-1.14.10-lib/lib -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/x86_64-unknown-linux-gnu/release/build/audioipc2-71356872b504e6ce/out -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/dist/bin -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/security/nss/lib/nss/nss_nss3 -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/security/nss/lib/ssl/ssl_ssl3 -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/config/external/nspr/pr -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/x86_64-unknown-linux-gnu/release/build/lmdb-rkv-sys-882883320752f997/out -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/dist/bin -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/security/nss/lib/nss/nss_nss3 -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/security/nss/lib/ssl/ssl_ssl3 -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/config/external/nspr/pr -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/x86_64-unknown-linux-gnu/release/build/mozglue-static-9d21631ee7675e71/out -L native=/nix/store/kglz9jdh55p7ygd6c2253qjchrkv3zy3-alsa-lib-1.2.12/lib -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/dist/bin -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/security/nss/lib/nss/nss_nss3 -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/security/nss/lib/ssl/ssl_ssl3 -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/config/external/nspr/pr -L native=/build/source/engine/obj-x86_64-unknown-linux-gnu/instrumented/x86_64-unknown-linux-gnu/release/build/swgl-17aedfea61b0f184/out` (signal: 9, SIGKILL: kill)
zen-browser-unwrapped> 00:20:54 20:51.98 make[4]: *** [/build/source/engine/config/makefiles/rust.mk:501: force-cargo-library-build] Error 101
zen-browser-unwrapped> 00:20:54 20:51.98 make[3]: *** [/build/source/engine/config/recurse.mk:72: toolkit/library/rust/target-objects] Error 2
zen-browser-unwrapped> 00:20:54 20:51.98 make[2]: *** [/build/source/engine/config/recurse.mk:34: compile] Error 2
zen-browser-unwrapped> 00:20:54 20:51.98 make[1]: *** [/build/source/engine/config/rules.mk:359: default] Error 2
zen-browser-unwrapped> 00:20:54 20:51.98 make: *** [client.mk:60: build] Error 2
zen-browser-unwrapped> 00:20:54 20:52.08 W 144 compiler warnings present.
zen-browser-unwrapped> 00:20:54 20:52.35 /nix/store/8jq3xqcw7cp459vfzgwbrj0ryyqhxaj3-libnotify-0.8.3/bin/notify-send '--app-name=Mozilla Build System' 'Mozilla Build System' 'Build failed'
zen-browser-unwrapped> 00:20:54  Config object not found by mach.
zen-browser-unwrapped> 00:20:54 Configure complete!
zen-browser-unwrapped> 00:20:54 Be sure to run |mach build| to pick up any changes
zen-browser-unwrapped> buildPhase completed in 21 minutes 8 seconds
zen-browser-unwrapped> Running phase: glibPreInstallPhase
zen-browser-unwrapped> Running phase: glibPreInstallPhase
zen-browser-unwrapped> Running phase: glibPreInstallPhase
zen-browser-unwrapped> Running phase: installPhase
zen-browser-unwrapped> no Makefile or custom installPhase, doing nothing
zen-browser-unwrapped> Running phase: glibPreFixupPhase
zen-browser-unwrapped> Running phase: glibPreFixupPhase
zen-browser-unwrapped> Running phase: glibPreFixupPhase
zen-browser-unwrapped> Running phase: gappsWrapperArgsHook
zen-browser-unwrapped> Running phase: dropIconThemeCache
zen-browser-unwrapped> Running phase: dropIconThemeCache
zen-browser-unwrapped> Running phase: dropIconThemeCache
zen-browser-unwrapped> Running phase: fixupPhase
error: builder for '/nix/store/q159sns8396gn0fvrdwk9avgqgc1187a-zen-browser-unwrapped-1.0.1-a.17.drv' failed to produce output path for output 'out' at '/nix/store/q159sns8396gn0fvrdwk9avgqgc1187a-zen-browser-unwrapped-1.0.1-a.17.drv.chroot/root/nix/store/v14zb8akb6g4h96naqvwgpxiyajq40k7-zen-browser-unwrapped-1.0.1-a.17'
error: 1 dependencies of derivation '/nix/store/rr3l5j9j4d6l488wq7672sc4w05jyn02-zen-browser-1.0.1-a.17.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5y0fs064zxafk1r7vwys3y32jm6ysr7j-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y6vccxym5kyb07xny509mbvdw95k5vd6-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ch871g7450xc4gjhbx2w1js8733g4br0-zen-browser-1.0.1-a.17-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dflmjh59q53xj6ln4zk89k27xjislsmz-home-manager-generation.drv' failed to build
```
