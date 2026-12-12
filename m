From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vsmartcard-vpcd: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:54:53 +0000
Message-ID: <601201.patch.f23ffdf6ce7c@nixpkgs.nixlore.dev>
In-Reply-To: <601201@nixpkgs.nixlore.dev>
References: <601201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601201/commits/f23ffdf6ce7cd687a7d659898aeb88a1827bdfba
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vsmartcard-vpcd/package.nix | 30 ++++++++++++++-------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/vs/vsmartcard-vpcd/package.nix b/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
index b85ec94a6ac3..3c5a171da416 100644
--- a/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
+++ b/pkgs/by-name/vs/vsmartcard-vpcd/package.nix
@@ -12,6 +12,17 @@
   help2man,
 }:
 
+let
+  pythonEnv = python3.withPackages (
+    pp: with pp; [
+      pyscard
+      pycrypto
+      pbkdf2
+      pillow
+      gnureadline
+    ]
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vsmartcard-vpcd";
   version = "0.10";
@@ -25,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/virtualsmartcard";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     libtool
@@ -36,18 +50,14 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     pcsclite
     qrencode
-    (python3.withPackages (
-      pp: with pp; [
-        pyscard
-        pycrypto
-        pbkdf2
-        pillow
-        gnureadline
-      ]
-    ))
+    pythonEnv
   ];
 
-  configureFlags = lib.optional stdenv.hostPlatform.isDarwin "--enable-infoplist";
+  configureFlags = [
+    # Interpreter of vicc
+    "PYTHON=${pythonEnv}/bin/python"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "--enable-infoplist";
 
   postFixup = ''
     wrapPythonPrograms
