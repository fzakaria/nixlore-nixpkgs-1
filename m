From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] ponyc, pony-corral: move to by-name
Date: Mon, 21 Apr 2025 05:19:16 +0000
Message-ID: <400460.patch.fd47d5d6b204@nixpkgs.nixlore.dev>
In-Reply-To: <400460@nixpkgs.nixlore.dev>
References: <400460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400460/commits/fd47d5d6b20483a36d5d95e5eb80926ad4f4d056
X-GitHub-Login: armadilloT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pony-corral/package.nix       |  42 +++++
 .../po/ponyc/disable-networking-tests.patch   |  16 ++
 pkgs/by-name/po/ponyc/fix-darwin-build.patch  |  18 ++
 pkgs/by-name/po/ponyc/package.nix             | 161 +++++++++++++++++
 pkgs/development/compilers/ponyc/default.nix  | 162 ------------------
 .../ponyc/disable-networking-tests.patch      |  16 --
 .../compilers/ponyc/fix-darwin-build.patch    |  18 --
 .../compilers/ponyc/pony-corral.nix           |  42 -----
 pkgs/top-level/all-packages.nix               |   4 -
 9 files changed, 237 insertions(+), 242 deletions(-)
 create mode 100644 pkgs/by-name/po/pony-corral/package.nix
 create mode 100644 pkgs/by-name/po/ponyc/disable-networking-tests.patch
 create mode 100644 pkgs/by-name/po/ponyc/fix-darwin-build.patch
 create mode 100644 pkgs/by-name/po/ponyc/package.nix
 delete mode 100644 pkgs/development/compilers/ponyc/default.nix
 delete mode 100644 pkgs/development/compilers/ponyc/disable-networking-tests.patch
 delete mode 100644 pkgs/development/compilers/ponyc/fix-darwin-build.patch
 delete mode 100644 pkgs/development/compilers/ponyc/pony-corral.nix

diff --git a/pkgs/by-name/po/pony-corral/package.nix b/pkgs/by-name/po/pony-corral/package.nix
new file mode 100644
index 000000000000..f56b4d0f5b19
--- /dev/null
+++ b/pkgs/by-name/po/pony-corral/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ponyc,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "corral";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "ponylang";
+    repo = "corral";
+    rev = finalAttrs.version;
+    hash = "sha256-arcMtCSbXFLBT2ygdj44UKMdGStlgHyiBgt5xZpPRhs=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ ponyc ];
+
+  installFlags = [
+    "prefix=${placeholder "out"}"
+    "install"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Corral is a dependency management tool for ponylang (ponyc)";
+    homepage = "https://www.ponylang.io";
+    changelog = "https://github.com/ponylang/corral/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [
+      redvers
+      numinit
+    ];
+    inherit (ponyc.meta) platforms;
+  };
+})
diff --git a/pkgs/by-name/po/ponyc/disable-networking-tests.patch b/pkgs/by-name/po/ponyc/disable-networking-tests.patch
new file mode 100644
index 000000000000..b3d83483a5f8
--- /dev/null
+++ b/pkgs/by-name/po/ponyc/disable-networking-tests.patch
@@ -0,0 +1,16 @@
+diff --git a/packages/net/_test.pony b/packages/net/_test.pony
+index 9044dfb1..f0ea10f7 100644
+--- a/packages/net/_test.pony
++++ b/packages/net/_test.pony
+@@ -26,11 +26,6 @@ actor \nodoc\ Main is TestList
+       test(_TestTCPThrottle)
+     end
+ 
+-    // Tests below exclude osx and are listed alphabetically
+-    ifdef not osx then
+-      test(_TestBroadcast)
+-    end
+-
+ class \nodoc\ _TestPing is UDPNotify
+   let _h: TestHelper
+   let _ip: NetAddress
diff --git a/pkgs/by-name/po/ponyc/fix-darwin-build.patch b/pkgs/by-name/po/ponyc/fix-darwin-build.patch
new file mode 100644
index 000000000000..bca8f19d537d
--- /dev/null
+++ b/pkgs/by-name/po/ponyc/fix-darwin-build.patch
@@ -0,0 +1,18 @@
+diff --git a/src/libponyc/codegen/genexe.c b/src/libponyc/codegen/genexe.c
+index 9ae3ff16..fdfe2bc5 100644
+--- a/src/libponyc/codegen/genexe.c
++++ b/src/libponyc/codegen/genexe.c
+@@ -296,10 +296,10 @@ static bool link_exe(compile_t* c, ast_t* program,
+   char* ld_cmd = (char*)ponyint_pool_alloc_size(ld_len);
+ 
+   snprintf(ld_cmd, ld_len,
+-    "%s -execute -arch %.*s "
++    "%s -execute "
+     "-o %s %s %s %s "
+-    "-L/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/lib -lSystem %s -platform_version macos '" STR(PONY_OSX_PLATFORM) "' '0.0.0'",
+-           linker, (int)arch_len, c->opt->triple, file_exe, file_o,
++    "-L@libSystem@/lib -lSystem %s -platform_version macos '" STR(PONY_OSX_PLATFORM) "' '0.0.0'",
++           linker, file_exe, file_o,
+            lib_args, ponyrt, sanitizer_arg
+     );
+ 
diff --git a/pkgs/by-name/po/ponyc/package.nix b/pkgs/by-name/po/ponyc/package.nix
new file mode 100644
index 000000000000..b290f5c69bb4
--- /dev/null
+++ b/pkgs/by-name/po/ponyc/package.nix
@@ -0,0 +1,161 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  coreutils,
+  libxml2,
+  lto ? true,
+  makeWrapper,
+  openssl,
+  pcre2,
+  pony-corral,
+  python3,
+  # Not really used for anything real, just at build time.
+  git,
+  replaceVars,
+  which,
+  z3,
+  cctools,
+  darwin,
+}:
+
+stdenv.mkDerivation (rec {
+  pname = "ponyc";
+  version = "0.59.0";
+
+  src = fetchFromGitHub {
+    owner = "ponylang";
+    repo = pname;
+    rev = version;
+    hash = "sha256-4gDv8UWTk0RWVNC4PU70YKSK9fIMbWBsQbHboVls2BA=";
+    fetchSubmodules = true;
+  };
+
+  benchmarkRev = "1.9.1";
+  benchmark = fetchFromGitHub {
+    owner = "google";
+    repo = "benchmark";
+    rev = "v${benchmarkRev}";
+    hash = "sha256-5xDg1duixLoWIuy59WT0r5ZBAvTR6RPP7YrhBYkMxc8=";
+  };
+
+  googletestRev = "1.15.2";
+  googletest = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "v${googletestRev}";
+    hash = "sha256-1OJ2SeSscRBNr7zZ/a8bJGIqAnhkg45re0j3DtPfcXM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    which
+    python3
+    git
+  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ cctools ];
+
+  buildInputs = [
+    libxml2
+    z3
+  ];
+
+  patches =
+    [
+      # Sandbox disallows network access, so disabling problematic networking tests
+      ./disable-networking-tests.patch
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      (replaceVars ./fix-darwin-build.patch {
+        libSystem = darwin.Libsystem;
+      })
+    ];
+
+  postUnpack = ''
+    mkdir -p $NIX_BUILD_TOP/deps
+    tar -C "$benchmark" -cf $NIX_BUILD_TOP/deps/benchmark-$benchmarkRev.tar .
+    tar -C "$googletest" -cf $NIX_BUILD_TOP/deps/googletest-$googletestRev.tar .
+  '';
+
+  dontConfigure = true;
+
+  postPatch = ''
+    substituteInPlace packages/process/_test.pony \
+        --replace-fail '"/bin/' '"${coreutils}/bin/' \
+        --replace-fail '=/bin' "${coreutils}/bin"
+    substituteInPlace src/libponyc/pkg/package.c \
+        --replace-fail "/usr/local/lib" "" \
+        --replace-fail "/opt/local/lib" ""
+
+    # Replace downloads with local copies.
+    substituteInPlace lib/CMakeLists.txt \
+        --replace-fail "https://github.com/google/benchmark/archive/v$benchmarkRev.tar.gz" "$NIX_BUILD_TOP/deps/benchmark-$benchmarkRev.tar" \
+        --replace-fail "https://github.com/google/googletest/archive/refs/tags/v$googletestRev.tar.gz" "$NIX_BUILD_TOP/deps/googletest-$googletestRev.tar"
+  '';
+
+  preBuild = ''
+    make libs build_flags=-j$NIX_BUILD_CORES
+    make configure build_flags=-j$NIX_BUILD_CORES
+  '';
+
+  makeFlags = [
+    "PONYC_VERSION=${version}"
+    "prefix=${placeholder "out"}"
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin ([ "bits=64" ] ++ lib.optional (!lto) "lto=no");
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=redundant-move"
+    "-Wno-error=implicit-fallthrough"
+  ];
+
+  # make: *** [Makefile:222: test-full-programs-release] Killed: 9
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  installPhase =
+    ''
+      makeArgs=(config=release prefix=$out)
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      makeArgs+=(bits=64)
+    ''
+    + lib.optionalString (stdenv.hostPlatform.isDarwin && !lto) ''
+      makeArgs+=(lto=no)
+    ''
+    + ''
+      make "''${makeArgs[@]}" install
+      wrapProgram $out/bin/ponyc \
+        --prefix PATH ":" "${stdenv.cc}/bin" \
+        --set-default CC "$CC" \
+        --prefix PONYPATH : "${
+          lib.makeLibraryPath [
+            pcre2
+            openssl
+            (placeholder "out")
+          ]
+        }"
+    '';
+
+  # Stripping breaks linking for ponyc
+  dontStrip = true;
+
+  passthru.tests.pony-corral = pony-corral;
+
+  meta = with lib; {
+    description = "Pony is an Object-oriented, actor-model, capabilities-secure, high performance programming language";
+    homepage = "https://www.ponylang.org";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [
+      kamilchm
+      patternspandemic
+      redvers
+      numinit
+    ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+  };
+})
diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
deleted file mode 100644
index 04383fe65153..000000000000
--- a/pkgs/development/compilers/ponyc/default.nix
+++ /dev/null
@@ -1,162 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  coreutils,
-  gcc,
-  libxml2,
-  lto ? true,
-  makeWrapper,
-  openssl,
-  pcre2,
-  pony-corral,
-  python3,
-  # Not really used for anything real, just at build time.
-  git,
-  replaceVars,
-  which,
-  z3,
-  cctools,
-  darwin,
-}:
-
-stdenv.mkDerivation (rec {
-  pname = "ponyc";
-  version = "0.59.0";
-
-  src = fetchFromGitHub {
-    owner = "ponylang";
-    repo = pname;
-    rev = version;
-    hash = "sha256-4gDv8UWTk0RWVNC4PU70YKSK9fIMbWBsQbHboVls2BA=";
-    fetchSubmodules = true;
-  };
-
-  benchmarkRev = "1.9.1";
-  benchmark = fetchFromGitHub {
-    owner = "google";
-    repo = "benchmark";
-    rev = "v${benchmarkRev}";
-    hash = "sha256-5xDg1duixLoWIuy59WT0r5ZBAvTR6RPP7YrhBYkMxc8=";
-  };
-
-  googletestRev = "1.15.2";
-  googletest = fetchFromGitHub {
-    owner = "google";
-    repo = "googletest";
-    rev = "v${googletestRev}";
-    hash = "sha256-1OJ2SeSscRBNr7zZ/a8bJGIqAnhkg45re0j3DtPfcXM=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    which
-    python3
-    git
-  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin) [ cctools ];
-
-  buildInputs = [
-    libxml2
-    z3
-  ];
-
-  patches =
-    [
-      # Sandbox disallows network access, so disabling problematic networking tests
-      ./disable-networking-tests.patch
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      (replaceVars ./fix-darwin-build.patch {
-        libSystem = darwin.Libsystem;
-      })
-    ];
-
-  postUnpack = ''
-    mkdir -p $NIX_BUILD_TOP/deps
-    tar -C "$benchmark" -cf $NIX_BUILD_TOP/deps/benchmark-$benchmarkRev.tar .
-    tar -C "$googletest" -cf $NIX_BUILD_TOP/deps/googletest-$googletestRev.tar .
-  '';
-
-  dontConfigure = true;
-
-  postPatch = ''
-    substituteInPlace packages/process/_test.pony \
-        --replace-fail '"/bin/' '"${coreutils}/bin/' \
-        --replace-fail '=/bin' "${coreutils}/bin"
-    substituteInPlace src/libponyc/pkg/package.c \
-        --replace-fail "/usr/local/lib" "" \
-        --replace-fail "/opt/local/lib" ""
-
-    # Replace downloads with local copies.
-    substituteInPlace lib/CMakeLists.txt \
-        --replace-fail "https://github.com/google/benchmark/archive/v$benchmarkRev.tar.gz" "$NIX_BUILD_TOP/deps/benchmark-$benchmarkRev.tar" \
-        --replace-fail "https://github.com/google/googletest/archive/refs/tags/v$googletestRev.tar.gz" "$NIX_BUILD_TOP/deps/googletest-$googletestRev.tar"
-  '';
-
-  preBuild = ''
-    make libs build_flags=-j$NIX_BUILD_CORES
-    make configure build_flags=-j$NIX_BUILD_CORES
-  '';
-
-  makeFlags = [
-    "PONYC_VERSION=${version}"
-    "prefix=${placeholder "out"}"
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin ([ "bits=64" ] ++ lib.optional (!lto) "lto=no");
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=redundant-move"
-    "-Wno-error=implicit-fallthrough"
-  ];
-
-  # make: *** [Makefile:222: test-full-programs-release] Killed: 9
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  installPhase =
-    ''
-      makeArgs=(config=release prefix=$out)
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      makeArgs+=(bits=64)
-    ''
-    + lib.optionalString (stdenv.hostPlatform.isDarwin && !lto) ''
-      makeArgs+=(lto=no)
-    ''
-    + ''
-      make "''${makeArgs[@]}" install
-      wrapProgram $out/bin/ponyc \
-        --prefix PATH ":" "${stdenv.cc}/bin" \
-        --set-default CC "$CC" \
-        --prefix PONYPATH : "${
-          lib.makeLibraryPath [
-            pcre2
-            openssl
-            (placeholder "out")
-          ]
-        }"
-    '';
-
-  # Stripping breaks linking for ponyc
-  dontStrip = true;
-
-  passthru.tests.pony-corral = pony-corral;
-
-  meta = with lib; {
-    description = "Pony is an Object-oriented, actor-model, capabilities-secure, high performance programming language";
-    homepage = "https://www.ponylang.org";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [
-      kamilchm
-      patternspandemic
-      redvers
-      numinit
-    ];
-    platforms = [
-      "x86_64-linux"
-      "x86_64-darwin"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ];
-  };
-})
diff --git a/pkgs/development/compilers/ponyc/disable-networking-tests.patch b/pkgs/development/compilers/ponyc/disable-networking-tests.patch
deleted file mode 100644
index b3d83483a5f8..000000000000
--- a/pkgs/development/compilers/ponyc/disable-networking-tests.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/packages/net/_test.pony b/packages/net/_test.pony
-index 9044dfb1..f0ea10f7 100644
---- a/packages/net/_test.pony
-+++ b/packages/net/_test.pony
-@@ -26,11 +26,6 @@ actor \nodoc\ Main is TestList
-       test(_TestTCPThrottle)
-     end
- 
--    // Tests below exclude osx and are listed alphabetically
--    ifdef not osx then
--      test(_TestBroadcast)
--    end
--
- class \nodoc\ _TestPing is UDPNotify
-   let _h: TestHelper
-   let _ip: NetAddress
diff --git a/pkgs/development/compilers/ponyc/fix-darwin-build.patch b/pkgs/development/compilers/ponyc/fix-darwin-build.patch
deleted file mode 100644
index bca8f19d537d..000000000000
--- a/pkgs/development/compilers/ponyc/fix-darwin-build.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/src/libponyc/codegen/genexe.c b/src/libponyc/codegen/genexe.c
-index 9ae3ff16..fdfe2bc5 100644
---- a/src/libponyc/codegen/genexe.c
-+++ b/src/libponyc/codegen/genexe.c
-@@ -296,10 +296,10 @@ static bool link_exe(compile_t* c, ast_t* program,
-   char* ld_cmd = (char*)ponyint_pool_alloc_size(ld_len);
- 
-   snprintf(ld_cmd, ld_len,
--    "%s -execute -arch %.*s "
-+    "%s -execute "
-     "-o %s %s %s %s "
--    "-L/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/lib -lSystem %s -platform_version macos '" STR(PONY_OSX_PLATFORM) "' '0.0.0'",
--           linker, (int)arch_len, c->opt->triple, file_exe, file_o,
-+    "-L@libSystem@/lib -lSystem %s -platform_version macos '" STR(PONY_OSX_PLATFORM) "' '0.0.0'",
-+           linker, file_exe, file_o,
-            lib_args, ponyrt, sanitizer_arg
-     );
- 
diff --git a/pkgs/development/compilers/ponyc/pony-corral.nix b/pkgs/development/compilers/ponyc/pony-corral.nix
deleted file mode 100644
index f56b4d0f5b19..000000000000
--- a/pkgs/development/compilers/ponyc/pony-corral.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  ponyc,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "corral";
-  version = "0.8.2";
-
-  src = fetchFromGitHub {
-    owner = "ponylang";
-    repo = "corral";
-    rev = finalAttrs.version;
-    hash = "sha256-arcMtCSbXFLBT2ygdj44UKMdGStlgHyiBgt5xZpPRhs=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [ ponyc ];
-
-  installFlags = [
-    "prefix=${placeholder "out"}"
-    "install"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Corral is a dependency management tool for ponylang (ponyc)";
-    homepage = "https://www.ponylang.io";
-    changelog = "https://github.com/ponylang/corral/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [
-      redvers
-      numinit
-    ];
-    inherit (ponyc.meta) platforms;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee6f685889c2..1284067d978f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6799,10 +6799,6 @@ with pkgs;
   open-watcom-bin-unwrapped = callPackage ../development/compilers/open-watcom/bin.nix { };
   open-watcom-bin = wrapWatcom open-watcom-bin-unwrapped { };
 
-  ponyc = callPackage ../development/compilers/ponyc { };
-
-  pony-corral = callPackage ../development/compilers/ponyc/pony-corral.nix { };
-
   replibyte = callPackage ../development/tools/database/replibyte {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
