From: "usertam" <code@usertam.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libfaketime: refactor to postPatch, makeFlags and preCheck
Date: Sat, 07 Jun 2025 15:56:21 +0000
Message-ID: <414782.patch.b7751352ec7f@nixpkgs.nixlore.dev>
In-Reply-To: <414782@nixpkgs.nixlore.dev>
References: <414782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414782/commits/b7751352ec7f7e85f4fd844daf5fb2e070bbda84
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to use a patch when it can be done with substituteInPlace.
---
 .../li/libfaketime/nix-store-date.patch       | 29 ----------------
 pkgs/by-name/li/libfaketime/package.nix       | 34 ++++++++++++-------
 2 files changed, 21 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/li/libfaketime/nix-store-date.patch

diff --git a/pkgs/by-name/li/libfaketime/nix-store-date.patch b/pkgs/by-name/li/libfaketime/nix-store-date.patch
deleted file mode 100644
index e93a7ec76507..000000000000
--- a/pkgs/by-name/li/libfaketime/nix-store-date.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From abd7dd05b440e3dc9621a1579e4afb0267897d9c Mon Sep 17 00:00:00 2001
-From: Finn Behrens <me@kloenk.de>
-Date: Fri, 5 Mar 2021 21:58:57 +0100
-Subject: [PATCH] use nix date path
-
----
- src/faketime.c | 6 +-----
- 1 file changed, 1 insertion(+), 5 deletions(-)
-
-diff --git a/src/faketime.c b/src/faketime.c
-index af618f2..48e47da 100644
---- a/src/faketime.c
-+++ b/src/faketime.c
-@@ -50,11 +50,7 @@
- 
- const char version[] = "0.9.10";
- 
--#if (defined __APPLE__) || (defined __sun)
--static const char *date_cmd = "gdate";
--#else
--static const char *date_cmd = "date";
--#endif
-+static const char *date_cmd = "@DATE_CMD@";
- 
- #define PATH_BUFSIZE 4096
- 
--- 
-2.24.3 (Apple Git-128)
-
diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
index bf97892dbe2c..72601edd0ef7 100644
--- a/pkgs/by-name/li/libfaketime/package.nix
+++ b/pkgs/by-name/li/libfaketime/package.nix
@@ -2,8 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  perl,
   coreutils,
+  perl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -17,20 +17,22 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Hd59b7pc6GIDvRR6EEosr/f8sKuV2q7RU7gDSaGFp3Y=";
   };
 
-  patches = [
-    ./nix-store-date.patch
-  ];
+  buildInputs = [ coreutils ];
 
-  postPatch = ''
-    patchShebangs test src
-    substituteInPlace test/functests/test_exclude_mono.sh src/faketime.c \
-      --replace-fail /bin/bash ${stdenv.shell}
-    substituteInPlace src/faketime.c \
-      --replace-fail @DATE_CMD@ ${lib.getExe' coreutils "date"}
-  '';
+  postPatch =
+    let
+      dateCmd = lib.getExe' coreutils "date";
+    in
+    ''
+      substituteInPlace src/faketime.c \
+        --replace-fail 'date_cmd = "date"' 'date_cmd = "${dateCmd}"' \
+        --replace-fail 'date_cmd = "gdate"' 'date_cmd = "${dateCmd}"'
+    '';
 
-  PREFIX = placeholder "out";
-  LIBDIRNAME = "/lib";
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "LIBDIRNAME=/lib"
+  ];
 
   env.NIX_CFLAGS_COMPILE = toString (
     lib.optionals stdenv.cc.isClang [
@@ -47,6 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  preCheck = ''
+    patchShebangs test
+    substituteInPlace test/functests/test_exclude_mono.sh \
+      --replace-fail '/bin/bash' '$0'
+  '';
+
   meta = {
     description = "Report faked system time to programs without having to change the system-wide time";
     homepage = "https://github.com/wolfcw/libfaketime/";
