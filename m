From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wezterm: unbundle vendored libraries
Date: Thu, 02 Jan 2025 20:10:21 +0000
Message-ID: <370353.patch.0984e8e3e8e4@nixpkgs.nixlore.dev>
In-Reply-To: <370353@nixpkgs.nixlore.dev>
References: <370353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370353/commits/0984e8e3e8e443d8234c0133c1a19149c9b0fd0a
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wezterm ships with an outdated version of zlib (1.2.11) that has some
known security issues:
- CVE-2018-25032
- CVE-2022-37434
- CVE-2023-45853

In general we should avoid shipping bundled libraries, so this also
unbundles the other libraries since upstream basically uses upstream
libraries without patches.

See: https://github.com/wez/wezterm/pull/6540.
---
 .../terminal-emulators/wezterm/default.nix    | 27 +++++++------------
 .../wezterm/zlib-fdopen.patch                 | 24 -----------------
 2 files changed, 10 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/applications/terminal-emulators/wezterm/zlib-fdopen.patch

diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index e00f8ede1e05..e2c81bdcafab 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -23,7 +23,9 @@
   nixosTests,
   runCommand,
   vulkan-loader,
-  fetchpatch2,
+  freetype,
+  libpng,
+  harfbuzz,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -34,24 +36,15 @@ rustPlatform.buildRustPackage rec {
     owner = "wez";
     repo = "wezterm";
     rev = version;
-    fetchSubmodules = true;
-    hash = "sha256-Az+HlnK/lRJpUSGm5UKyma1l2PaBKNCGFiaYnLECMX8=";
+    hash = "sha256-hhuzs89wWKc7n6HMKriWvV+pLhfLvO06XRWtmdCQ0rs=";
   };
 
-  patches = [
-    # Remove unused `fdopen` in vendored zlib, which causes compilation failures with clang 19 on Darwin.
-    # Ref: https://github.com/madler/zlib/commit/4bd9a71f3539b5ce47f0c67ab5e01f3196dc8ef9
-    ./zlib-fdopen.patch
-
-    # Fix platform check in vendored libpng with clang 19 on Darwin.
-    (fetchpatch2 {
-      url = "https://github.com/pnggroup/libpng/commit/893b8113f04d408cc6177c6de19c9889a48faa24.patch?full_index=1";
-      extraPrefix = "deps/freetype/libpng/";
-      stripLen = 1;
-      excludes = [ "deps/freetype/libpng/AUTHORS" ];
-      hash = "sha256-zW/oUo2EGcnsxAfbbbhTKGui/lwCqovyrvUnylfRQzc=";
-    })
-  ];
+  prePatch = ''
+    tar -xf ${freetype.src} --strip-components=1 -C deps/freetype/freetype2
+    tar -xf ${libpng.src} --strip-components=1 -C deps/freetype/libpng
+    tar -xf ${zlib.src} --strip-components=1 -C deps/freetype/zlib
+    tar -xf ${harfbuzz.src} --strip-components=1 -C deps/harfbuzz/harfbuzz
+  '';
 
   postPatch = ''
     cp ${./Cargo.lock} Cargo.lock
diff --git a/pkgs/applications/terminal-emulators/wezterm/zlib-fdopen.patch b/pkgs/applications/terminal-emulators/wezterm/zlib-fdopen.patch
deleted file mode 100644
index c4f78035e01d..000000000000
--- a/pkgs/applications/terminal-emulators/wezterm/zlib-fdopen.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-Submodule deps/freetype/zlib contains modified content
-diff --git a/deps/freetype/zlib/zutil.h b/deps/freetype/zlib/zutil.h
-index b079ea6..4e94f2f 100644
---- a/deps/freetype/zlib/zutil.h
-+++ b/deps/freetype/zlib/zutil.h
-@@ -130,17 +130,8 @@ extern z_const char * const z_errmsg[10]; /* indexed by 2-zlib_error */
- #  endif
- #endif
- 
--#if defined(MACOS) || defined(TARGET_OS_MAC)
-+#if defined(MACOS)
- #  define OS_CODE  7
--#  ifndef Z_SOLO
--#    if defined(__MWERKS__) && __dest_os != __be_os && __dest_os != __win32_os
--#      include <unix.h> /* for fdopen */
--#    else
--#      ifndef fdopen
--#        define fdopen(fd,mode) NULL /* No fdopen() */
--#      endif
--#    endif
--#  endif
- #endif
- 
- #ifdef __acorn
