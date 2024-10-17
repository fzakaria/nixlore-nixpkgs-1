From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Thu, 17 Oct 2024 01:25:16 +0000
Message-ID: <347222.rc1803986081@nixpkgs.nixlore.dev>
In-Reply-To: <347222.rc1802501046@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.rc1802501046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1803986081
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix

> Looks like I may need to add a surfer bootstrap step. But it's 1am and I need to get up early. If anyone else has any suggestions let me know. I'll try it tomorrow.
>
> ```
> 00:00:00 Starting build...
> 00:00:00 Building for "linux"...
>  WARNING If you get any dependency errors, try running |surfer bootstrap|.
> 00:00:02 Mach and the build system store shared state in a common directory
> 00:00:02 on the filesystem. The following directory will be created:
> 00:00:02   /build/.mozbuild
> 00:00:02 If you would like to use a different directory, rename or move it to your
> 00:00:02 desired location, and set the MOZBUILD_STATE_PATH environment variable
> 00:00:02 accordingly.
> 00:00:02 Creating default state directory: /build/.mozbuild
> 00:00:02 Running "pip check" to verify compatibility between the system Python and the "mach" site.
> 00:00:02 Creating local state directory: /build/.mozbuild/srcdirs/engine-3c63c78c39d0
> 00:00:02 Running "pip check" to verify compatibility between the system Python and the "build" site.
> 00:00:02 W Clobber not needed.
> 00:00:02 Using Python 3.12.5 from /build/.mozbuild/srcdirs/engine-3c63c78c39d0/_virtualenvs/build/bin/python
> 00:00:02 Adding configure options from /build/source/engine/mozconfig
> 00:00:02   --with-app-name=zen
> 00:00:02   --with-app-basename=Zen
> 00:00:02   --enable-official-branding
> 00:00:02   --with-l10n-base=/build/source/engine/browser/locales
> 00:00:02   --enable-application=browser
> 00:00:02   --enable-bootstrap
> 00:00:02   --enable-release
> 00:00:02   --disable-debug
> 00:00:02   --disable-debug-symbols
> 00:00:02   --disable-debug-js-modules
> 00:00:02   --disable-tests
> 00:00:02   --disable-jprof
> 00:00:02   --disable-vtune
> 00:00:02   --enable-rust-simd
> 00:00:02   --enable-wasm-simd
> 00:00:02   --enable-proxy-bypass-protection
> 00:00:02   --enable-hardening
> 00:00:02   --disable-profiling
> 00:00:02   --disable-crashreporter
> 00:00:02   --disable-geckodriver
> 00:00:02   --disable-rust-tests
> 00:00:02   --disable-default-browser-agent
> 00:00:02   --enable-lto=cross,thin
> 00:00:02   --enable-jemalloc
> 00:00:02   OPT_LEVEL=3
> 00:00:02   RUSTC_OPT_LEVEL=3
> 00:00:02   --enable-updater
> 00:00:02   --enable-unverified-updates
> 00:00:02   --enable-raw
> 00:00:02   --enable-webrtc
> 00:00:02   --enable-jxl
> 00:00:02   --enable-av1
> 00:00:02   --enable-eme=widevine
> 00:00:02   --with-unsigned-addon-scopes=app,system
> 00:00:02   --disable-dmd
> 00:00:02   --enable-linker=lld
> 00:00:02   --disable-elf-hack
> 00:00:02   --disable-necko-wifi
> 00:00:02   --enable-install-strip
> 00:00:02   --enable-strip
> 00:00:02   MOZ_PGO=1
> 00:00:02   --enable-wasm-avx
> 00:00:02   --enable-optimize=-O3 -march=x86-64-v3 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -maes -mpopcnt -mpclmul
> 00:00:02   --target=x86_64-pc-linux
> 00:00:02   --enable-alsa
> 00:00:02   --enable-pulseaudio
> 00:00:02   --prefix=/nix/store/ikz57mwhp93fabm9x4d2fg5vb36vxqa7-zen-browser-unwrapped-1.0.1-a.10
> 00:00:02   --disable-bootstrap
> 00:00:02   --disable-updater
> 00:00:02   --enable-default-toolkit=cairo-gtk3-wayland
> 00:00:02   --enable-system-pixman
> 00:00:02   --with-distribution-id=org.nixos
> 00:00:02   --with-libclang-path=/nix/store/0l6fpfsdyq57ri76m2h23wyqp5vfnznz-clang-18.1.8-lib/lib
> 00:00:02   --with-system-ffi
> 00:00:02   --with-system-icu
> 00:00:02   --with-system-jpeg
> 00:00:02   --with-system-libevent
> 00:00:02   --with-system-libvpx
> 00:00:02   --with-system-nspr
> 00:00:02   --with-system-nss
> 00:00:02   --with-system-png
> 00:00:02   --with-system-webp
> 00:00:02   --with-system-zlib
> 00:00:02   --with-wasi-sysroot=/nix/store/q2hr8vfjigx5qfarfjlz7r0xv8vj6ca4-wasi-sysroot
> 00:00:02   --host=aarch64-unknown-linux-gnu
> 00:00:02   --target=aarch64-unknown-linux-gnu
> 00:00:02   --enable-alsa
> 00:00:02   --enable-ffmpeg
> 00:00:02   --enable-necko-wifi
> 00:00:02   --enable-negotiateauth
> 00:00:02   --enable-jack
> 00:00:02   --enable-jemalloc
> 00:00:02   --enable-pulseaudio
> 00:00:02   --enable-sndio
> 00:00:02   --enable-webrtc
> 00:00:02   --enable-release
> 00:00:02   --enable-debug-symbols
> 00:00:02   --disable-debug
> 00:00:02   --enable-optimize
> 00:00:02   --enable-rust-simd
> 00:00:02   --with-branding=browser/branding/alpha
> 00:00:02   --enable-unverified-updates
> 00:00:02   --enable-update-channel=alpha
> 00:00:02   MOZ_BRANDING_DIRECTORY=branding/unofficial
> 00:00:02   MOZ_APPUPDATE_HOST=updates.zen-browser.app
> 00:00:02   MOZ_APP_DISPLAYNAME=Zen Browser
> 00:00:02   RUSTFLAGS= -C target-cpu=x86-64-v3 -C target-feature=+sse4.1 -C target-feature=+avx2 -C codegen-units=1 -Clink-args=--icf=safe
> 00:00:02   MOZ_PGO=1
> 00:00:02   MOZ_LTO=cross,thin
> 00:00:02   LDFLAGS= -Wl,-O3 -Wl,-mllvm,-fp-contract=fast -march=x86-64-v3
> 00:00:02   MOZ_SOURCE_CHANGESET=7d7963f52dfe7790c60c6e48b1e6bcd24c6b8cb5
> 00:00:02   STRIP_FLAGS=--strip-debug --strip-unneeded
> 00:00:02   MOZ_SOURCE_REPO=https://github.com/zen-browser/desktop
> 00:00:02   MOZ_USER_DIR=Zen Browser
> 00:00:02   MOZ_PACKAGE_JSSHELL=1
> 00:00:02   CXXFLAGS= -O3 -flto=thin -ffp-contract=fast -march=x86-64-v3 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -mavx2 -mfma -maes -mpopcnt -mpclmul
> 00:00:02   MOZILLA_OFFICIAL=1
> 00:00:02   RUSTC_OPT_LEVEL=3
> 00:00:02   MOZ_DISTRIBUTION_ID=com.zen.browser
> 00:00:02   OPT_LEVEL=3
> 00:00:02   MOZ_OPTIMIZE=2
> 00:00:02   VERBOSE=1
> 00:00:02   MOZ_APP_PROFILE=zen
> 00:00:02   ZEN_FIREFOX_VERSION=131.0.3
> 00:00:02   MOZ_REQUIRE_SIGNING=
> 00:00:02   POLLY=-mllvm -polly -mllvm -polly-2nd-level-tiling -mllvm -polly-loopfusion-greedy -mllvm -polly-pattern-matching-based-opts -mllvm -polly-position=before-vectorizer -mllvm -polly-vectorizer=stripmine
> 00:00:02   CPPFLAGS= -O3 -ffp-contract=fast -march=x86-64-v3 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -mavx2 -mfma -maes -mpopcnt -mpclmul
> 00:00:02   MOZ_APP_BASENAME=Zen
> 00:00:02   MOZ_INCLUDE_SOURCE_INFO=1
> 00:00:02   CFLAGS= -O3 -ffp-contract=fast -march=x86-64-v3 -msse3 -mssse3 -msse4.1 -msse4.2 -mavx -mavx2 -mfma -maes -mpopcnt -mpclmul
> 00:00:02   AUTOCLOBBER=1
> 00:00:02   MOZ_OFFICIAL_BRANDING_DIRECTORY=branding/unofficial
> 00:00:02 checking for vcs source checkout... git
> 00:00:02 checking for a shell... /nix/store/w7r5zwsyfrd99sbnfr7zrg7xhv8gq7nf-bash-5.2p32/bin/bash
> 00:00:02 checking for host system type... aarch64-unknown-linux-gnu
> 00:00:02 checking for target system type... aarch64-unknown-linux-gnu
> 00:00:02 checking whether cross compiling... no
> 00:00:02 checking for the target C compiler... /nix/store/2lgkq0afq8l6gcy34hfai6kvrlc5ja6i-clang-wrapper-18.1.8/bin/clang
> 00:00:02 checking for ccache... not found
> 00:00:03 checking whether the target C compiler can be used... yes
> 00:00:03 checking for the target C++ compiler... /nix/store/2lgkq0afq8l6gcy34hfai6kvrlc5ja6i-clang-wrapper-18.1.8/bin/clang++
> 00:00:03 checking whether the target C++ compiler can be used... yes
> 00:00:03 checking for unwind.h... yes
> 00:00:03 checking for target linker... lld
> 00:00:03 checking for _Unwind_Backtrace... yes
> 00:00:03 Traceback (most recent call last):
> 00:00:03   File "/build/source/engine/configure.py", line 351, in <module>
> 00:00:03     sys.exit(main(sys.argv))
> 00:00:03              ^^^^^^^^^^^^^^
> 00:00:03   File "/build/source/engine/configure.py", line 141, in main
> 00:00:03     sandbox.run()
> 00:00:03   File "/build/source/engine/python/mozbuild/mozbuild/configure/__init__.py", line 522, in run
> 00:00:03     self._value_for(option)
> 00:00:03   File "/build/source/engine/python/mozbuild/mozbuild/configure/__init__.py", line 627, in _value_for
> 00:00:03     return self._value_for_option(obj)
> 00:00:03            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
> 00:00:03   File "/build/source/engine/python/mozbuild/mozbuild/util.py", line 916, in method_call
> 00:00:03     cache[args] = self.func(instance, *args)
> 00:00:03                   ^^^^^^^^^^^^^^^^^^^^^^^^^^
> 00:00:03   File "/build/source/engine/python/mozbuild/mozbuild/configure/__init__.py", line 694, in _value_for_option
> 00:00:03     raise InvalidOptionError(
> 00:00:03 mozbuild.configure.options.InvalidOptionError: --enable-eme is not available in this configuration
> 00:00:03 W Exception when writing resource usage file: [Errno 2] No such file or directory: '/build/source/engine/obj-aarch64-unknown-linux-gnu/instrumented/.mozbuild/profile_build_resources.json'
> 00:00:03  Config object not found by mach.
> 00:00:03 *** Fix above errors and then restart with "./mach build"
> Running phase: glibPreInstallPhase
> Running phase: glibPreInstallPhase
> Running phase: glibPreInstallPhase
> Running phase: installPhase
> no Makefile or custom installPhase, doing nothing
> Running phase: glibPreFixupPhase
> Running phase: glibPreFixupPhase
> Running phase: glibPreFixupPhase
> Running phase: gappsWrapperArgsHook
> Running phase: dropIconThemeCache
> Running phase: dropIconThemeCache
> Running phase: dropIconThemeCache
> Running phase: fixupPhase
> error: builder for '/nix/store/6sv6mni43vwyayral1bbjbd8gmrpjci5-zen-browser-unwrapped-1.0.1-a.10.drv' failed to produce output path for output 'out' at '/nix/store/6sv6mni43vwyayral1bbjbd8gmrpjci5-zen-browser-unwrapped-1.0.1-a.10.drv.chroot/root/nix/store/ikz57mwhp93fabm9x4d2fg5vb36vxqa7-zen-browser-unwrapped-1.0.1-a.10'
> ```
any luck?
