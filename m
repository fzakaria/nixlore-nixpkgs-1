From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picolibc 1.8.9-2 -> 1.8.10-2
Date: Tue, 24 Jun 2025 19:46:10 +0000
Message-ID: <419667.patch.c9b1c412f21f@nixpkgs.nixlore.dev>
In-Reply-To: <419667@nixpkgs.nixlore.dev>
References: <419667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419667/commits/c9b1c412f21f19e4ff4027a41c719d7f5b48b57a
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picolibc/package.nix | 246 +++++++--------------------
 1 file changed, 63 insertions(+), 183 deletions(-)

diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
index 40c4c5c84990..4d96e9a8b342 100644
--- a/pkgs/by-name/pi/picolibc/package.nix
+++ b/pkgs/by-name/pi/picolibc/package.nix
@@ -1,103 +1,21 @@
 {
-  stdenv,
-  fetchFromGitHub,
   lib,
+  stdenvNoLibc,
+  buildPackages,
+  fetchFromGitHub,
   meson,
   ninja,
   nix-update-script,
   pkgsCross,
-
-  # General Build Options
-  # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L40-L57
-  multilib ? true,
-  sanitize-bounds ? false,
-  sanitize-trap-on-error ? false,
-  profile ? false,
-  analyzer ? false,
-  assert-verbose ? true,
-  fast-strcmp ? true,
-
-  # Testing options
-  # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L75
-  picolib ? stdenv.hostPlatform.isNone,
-  semihost ? stdenv.hostPlatform.isNone,
-
-  # Stdio Options
-  # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L114
-  tinystdio ? true,
-  io-c99-formats ? true,
-  io-long-long ? false,
-  io-pos-args ? false,
-  io-long-double ? false,
-
-  # Tinystdio options
-  # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L129
-  io-float-exact ? true,
-  atomic-ungetc ? true,
-  posix-console ? !stdenv.hostPlatform.isNone,
-  format-default ? "double",
-  printf-aliases ? true,
-  io-percent-b ? false,
-  printf-small-ultoa ? true,
-  printf-percent-n ? false,
-  minimal-io-long-long ? false,
-  fast-bufio ? false,
-  io-wchar ? false,
-
-  # Internaltionalization options
-  # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L181
-  mb-capable ? false,
-  mb-extended-charsets ? false,
-  mb-ucs-charsets ? "auto",
-  mb-iso-charsets ? "auto",
-  mb-jis-charsets ? "auto",
-  mb-windows-charsets ? "auto",
-
-  # Startup/shutdown options
-  # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L198
-  picocrt ? stdenv.hostPlatform.isNone,
-  picocrt-enable-mmu ? true,
-  picocrt-lib ? true,
-  picoexit ? true,
-  initfini-array ? true,
-  crt-runtime-size ? false,
-
-  # Legacy (non-picoexit) startup/shutdown options
-  # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L217
-  newlib-atexit-dynamic-alloc ? false,
-  newlib-global-atexit ? !stdenv.hostPlatform.isNone,
-  newlib-register-fini ? false,
-
-  # Malloc options
-  # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L228
-  newlib-nano-malloc ? true,
-  nano-malloc-clear-freed ? false,
-
-  # Locking options
-  # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L237
-  single-thread ? false,
-
-  # TLS storage options
-  # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L244
-  thread-local-storage ? "picolibc",
-  tls-model ? if stdenv.hostPlatform.isNone then "local-exec" else "global-dynamic",
-  newlib-global-errno ? false,
-  errno-function ? if stdenv.hostPlatform.isNone then "false" else "auto",
-  tls-rp2040 ? false,
-
-  # Math options
-  # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/meson_options.txt#L261
-  want-math-errno ? false,
 }:
 let
   inherit (lib.strings) mesonBool mesonOption;
 
-  canExecute = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  canExecute = stdenvNoLibc.buildPlatform.canExecute stdenvNoLibc.hostPlatform;
 in
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoLibc.mkDerivation (finalAttrs: {
   pname = "picolibc";
-  version = "1.8.9-2";
-  strictDeps = true;
+  version = "1.8.10-2";
 
   outputs = [
     "out"
@@ -108,88 +26,54 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "picolibc";
     repo = "picolibc";
     tag = finalAttrs.version;
-    hash = "sha256-djOZKkinsaaYD4tUEA6mKdo+5em0GP1/+rI0mIm7Vs8=";
+    hash = "sha256-riQWdqi5LIng7+ZZNMWr1Dvxg/hWVRC1x8UEfK8IRC4=";
   };
 
-  nativeBuildInputs = [
+  postPatch = ''
+    patchShebangs scripts
+  '';
+
+  strictDeps = true;
+  depsBuildBuild = [
+    # Prepare for hooking up to stdenv libc
+    # Requires meson is in depsBuildBuild
+    buildPackages.stdenv.cc
     meson
-    ninja
   ];
 
-  # Default values taken from
-  # Build fails without using them.
-  # https://github.com/picolibc/picolibc/blob/e57b766cb5d80f23c20d05ab067001d85910f927/doc/os.md?plain=1#L183
-  mesonFlags = [
-    (mesonBool "multilib" multilib)
-    (mesonBool "sanitize-bounds" sanitize-bounds)
-    (mesonBool "sanitize-trap-on-error" sanitize-trap-on-error)
-    (mesonBool "profile" profile)
-    (mesonBool "analyzer" analyzer)
-    (mesonBool "assert-verbose" assert-verbose)
-    (mesonBool "fast-strcmp" fast-strcmp)
+  nativeBuildInputs = [
+    ninja
+  ];
 
-    # Testing options
-    (mesonBool "picolib" picolib)
-    (mesonBool "semihost" semihost)
-    (mesonBool "use-stdlib" true)
+  hardeningDisable = [ "pie" ];
 
-    # Install options
+  mesonFlags = [
+    # https://github.com/picolibc/picolibc/blob/1.8.10-2/scripts/do-configure#L74
+    (mesonBool "tinystdio" false)
     (mesonOption "specsdir" "${placeholder "dev"}/lib")
-
-    (mesonBool "tinystdio" tinystdio)
-    (mesonBool "io-c99-formats" io-c99-formats)
-    (mesonBool "io-long-long" io-long-long)
-    (mesonBool "io-pos-args" io-pos-args)
-    (mesonBool "io-long-double" io-long-double)
-
-    (mesonBool "io-float-exact" io-float-exact)
-    (mesonBool "atomic-ungetc" atomic-ungetc)
-    (mesonBool "posix-console" posix-console)
-    (mesonOption "format-default" format-default)
-    (mesonBool "printf-aliases" printf-aliases)
-    (mesonBool "io-percent-b" io-percent-b)
-    (mesonBool "printf-small-ultoa" printf-small-ultoa)
-    (mesonBool "printf-percent-n" printf-percent-n)
-    (mesonBool "minimal-io-long-long" minimal-io-long-long)
-    (mesonBool "fast-bufio" fast-bufio)
-    (mesonBool "io-wchar" io-wchar)
-
-    (mesonBool "mb-capable" mb-capable)
-    (mesonBool "mb-extended-charsets" mb-extended-charsets)
-    (mesonOption "mb-ucs-charsets" mb-ucs-charsets)
-    (mesonOption "mb-iso-charsets" mb-iso-charsets)
-    (mesonOption "mb-jis-charsets" mb-jis-charsets)
-    (mesonOption "mb-windows-charsets" mb-windows-charsets)
-
-    (mesonBool "picocrt" picocrt)
-    (mesonBool "picocrt-enable-mmu" picocrt-enable-mmu)
-    (mesonBool "picocrt-lib" picocrt-lib)
-    (mesonBool "picoexit" picoexit)
-    (mesonBool "newlib-initfini-array" initfini-array)
-    (mesonBool "crt-runtime-size" crt-runtime-size)
-
-    (mesonBool "newlib-atexit-dynamic-alloc" newlib-atexit-dynamic-alloc)
-    (mesonBool "newlib-global-atexit" newlib-global-atexit)
-    (mesonBool "newlib-register-fini" newlib-register-fini)
-
-    (mesonBool "newlib-nano-malloc" newlib-nano-malloc)
-    (mesonBool "nano-malloc-clear-freed" nano-malloc-clear-freed)
-
-    (mesonBool "newlib-multithread" (!single-thread))
-
-    (mesonOption "thread-local-storage" thread-local-storage)
-    (mesonOption "tls-model" tls-model)
-    (mesonBool "newlib-global-errno" newlib-global-errno)
-    (mesonOption "errno-function" errno-function)
-    (mesonBool "tls-rp2040" tls-rp2040)
-
-    (mesonBool "want-math-errno" want-math-errno)
   ]
-  ++ lib.optionals finalAttrs.doCheck [
-    (mesonBool "tests" true)
-    # Something is broken with this and I'm not sure what.
-    (mesonOption "tests-cdefs" "false")
-  ];
+  ++ lib.optionals (!stdenvNoLibc.hostPlatform.isNone) [
+    # https://github.com/picolibc/picolibc/blob/0c6e6c69b6d78363d8e42a3861243b99bc6abb4b/scripts/do-native-configure#L37
+    (mesonOption "tls-model" "global-dynamic")
+    (mesonBool "thread-local-storage" true)
+    (mesonOption "errno-function" "auto")
+    (mesonBool "multilib" false)
+    (mesonBool "picolib" false)
+    (mesonBool "picocrt" false)
+    (mesonBool "semihost" false)
+    (mesonBool "posix-console" true)
+    (mesonBool "native-tests" true)
+    (mesonBool "newlib-global-atexit" true)
+    (mesonBool "initfini-array" false)
+    (mesonBool "use-stdlib" true)
+    (mesonBool "sanitize-bounds" true)
+  ]
+  # https://github.com/picolibc/picolibc/blob/1.8.10-2/scripts/do-x86_64-configure
+  # https://github.com/picolibc/picolibc/blob/1.8.10-2/scripts/do-x86-configure
+  ++ lib.optional stdenvNoLibc.hostPlatform.isx86 (mesonBool "tests-enable-posix-io" false)
+  # https://github.com/picolibc/picolibc/blob/1.8.10-2/scripts/do-x86_64-configure
+  ++ lib.optional stdenvNoLibc.hostPlatform.isx86_64 (mesonBool "multilib" false)
+  ++ lib.optional finalAttrs.doCheck (mesonBool "tests" true);
 
   doCheck = canExecute;
 
@@ -200,26 +84,22 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  meta =
-    let
-      inherit (lib) licenses maintainers;
-    in
-    {
-      description = "C library designed for embedded 32- and 64- bit systems";
-      longDescription = ''
-        Picolibc is library offering standard C library APIs that targets
-        small embedded systems with limited RAM. Picolibc was formed by blending
-        code from [Newlib](http://sourceware.org/newlib/) and
-        [AVR Libc](https://www.nongnu.org/avr-libc/).
-      '';
-      homepage = "https://keithp.com/picolibc/";
-      changelog = "https://github.com/picolibc/picolibc/releases/tag/${finalAttrs.version}";
-      license = [
-        licenses.bsd2
-        licenses.bsd3
-      ];
-      maintainers = [ maintainers.RossSmyth ];
-      # https://github.com/picolibc/picolibc/tree/db4d0fe5952d5ecd714781e3212d4086d970735a?tab=readme-ov-file#supported-architectures
-      platforms = lib.platforms.all;
-    };
+  meta = {
+    description = "C library designed for embedded 32- and 64- bit systems";
+    longDescription = ''
+      Picolibc is library offering standard C library APIs that targets
+      small embedded systems with limited RAM. Picolibc was formed by blending
+      code from [Newlib](http://sourceware.org/newlib/) and
+      [AVR Libc](https://www.nongnu.org/avr-libc/).
+    '';
+    homepage = "https://keithp.com/picolibc/";
+    changelog = "https://github.com/picolibc/picolibc/releases/tag/${finalAttrs.version}";
+    license = with lib.licenses; [
+      bsd2
+      bsd3
+    ];
+    maintainers = with lib.maintainers; [ RossSmyth ];
+    # https://github.com/picolibc/picolibc/tree/51a8b32857e75345c37652a80b5cda98b28d69e5?tab=readme-ov-file#supported-architectures
+    platforms = lib.platforms.all;
+  };
 })
