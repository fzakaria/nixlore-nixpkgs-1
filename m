From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tdb: fix FreeBSD cross build by vendoring configure answers
Date: Wed, 05 Mar 2025 20:58:01 +0000
Message-ID: <387401.patch.aede63e568e8@nixpkgs.nixlore.dev>
In-Reply-To: <387401@nixpkgs.nixlore.dev>
References: <387401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387401/commits/aede63e568e8c9e3b0ac4cd538144c0d39586b4a
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdb/answers-x86_64-freebsd | 14 +++++++
 pkgs/by-name/td/tdb/package.nix            | 45 ++++++++++++++++++----
 2 files changed, 51 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/td/tdb/answers-x86_64-freebsd

diff --git a/pkgs/by-name/td/tdb/answers-x86_64-freebsd b/pkgs/by-name/td/tdb/answers-x86_64-freebsd
new file mode 100644
index 000000000000..1d4dff29c324
--- /dev/null
+++ b/pkgs/by-name/td/tdb/answers-x86_64-freebsd
@@ -0,0 +1,14 @@
+Checking uname sysname type: "FreeBSD"
+Checking uname machine type: "amd64"
+Checking uname release type: "14.0-RELEASE"
+Checking uname version type: "FreeBSD 14.0-RELEASE #0 releng/14.0-n265380-f9716eee8ab4: Fri Nov 10 05:57:23 UTC 2023     root@releng1.nyi.freebsd.org:/usr/obj/usr/src/amd64.amd64/sys/GENERIC"
+rpath library support: OK
+-Wl,--version-script support: OK
+Checking getconf LFS_CFLAGS: (64, "")
+Checking for large file support without additional flags: OK
+Checking correct behavior of strtoll: OK
+Checking for working strptime: NO
+Checking for C99 vsnprintf: "1"
+Checking for HAVE_SHARED_MMAP: OK
+Checking for HAVE_INCOHERENT_MMAP: NO
+Checking for HAVE_SECURE_MKSTEMP: OK
diff --git a/pkgs/by-name/td/tdb/package.nix b/pkgs/by-name/td/tdb/package.nix
index 439256acb8a6..d247c82a9a30 100644
--- a/pkgs/by-name/td/tdb/package.nix
+++ b/pkgs/by-name/td/tdb/package.nix
@@ -13,6 +13,19 @@
   docbook_xml_dtd_45,
 }:
 
+let
+  needsAnswers =
+    stdenv.hostPlatform != stdenv.buildPlatform
+    && !(stdenv.hostPlatform.emulatorAvailable buildPackages);
+  answers =
+    {
+      # PYTHONHASHSEED=1 python3.9 ./buildtools/bin/waf configure --bundled-libraries=NONE --builtin-libraries=replace --cross-compile --cross-execute=' ' --cross-answers=answers
+      x86_64-freebsd = ./answers-x86_64-freebsd;
+    }
+    .${stdenv.hostPlatform.system}
+      or (throw "Need pre-generated answers file to compile for ${stdenv.hostPlatform.system}");
+in
+
 stdenv.mkDerivation rec {
   pname = "tdb";
   version = "1.4.12";
@@ -39,10 +52,15 @@ stdenv.mkDerivation rec {
 
   # otherwise the configure script fails with
   # PYTHONHASHSEED=1 missing! Don't use waf directly, use ./configure and make!
-  preConfigure = ''
-    export PKGCONFIG="$PKG_CONFIG"
-    export PYTHONHASHSEED=1
-  '';
+  preConfigure =
+    ''
+      export PKGCONFIG="$PKG_CONFIG"
+      export PYTHONHASHSEED=1
+    ''
+    + lib.optionalString needsAnswers ''
+      cp ${answers} answers
+      chmod +w answers
+    '';
 
   wafPath = "buildtools/bin/waf";
 
@@ -51,10 +69,21 @@ stdenv.mkDerivation rec {
       "--bundled-libraries=NONE"
       "--builtin-libraries=replace"
     ]
-    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-      "--cross-compile"
-      "--cross-execute=${stdenv.hostPlatform.emulator buildPackages}"
-    ];
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) (
+      [
+        "--cross-compile"
+      ]
+      ++ (
+        if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
+          [
+            "--cross-execute=${stdenv.hostPlatform.emulator buildPackages}"
+          ]
+        else
+          [
+            "--cross-answers=answers"
+          ]
+      )
+    );
 
   postFixup =
     if stdenv.hostPlatform.isDarwin then
