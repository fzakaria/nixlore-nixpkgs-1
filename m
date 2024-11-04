From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aribb25: format
Date: Mon, 04 Nov 2024 23:21:31 +0000
Message-ID: <353728.patch.f225300be4c9@nixpkgs.nixlore.dev>
In-Reply-To: <353728@nixpkgs.nixlore.dev>
References: <353728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353728/commits/f225300be4c95a1b03031e5522f389b9ba42a152
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/aribb25/default.nix | 52 ++++++++++---------
 1 file changed, 27 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/libraries/aribb25/default.nix b/pkgs/development/libraries/aribb25/default.nix
index 4079f6278235..2c22c586b6fb 100644
--- a/pkgs/development/libraries/aribb25/default.nix
+++ b/pkgs/development/libraries/aribb25/default.nix
@@ -1,12 +1,13 @@
-{ stdenv
-, lib
-, fetchFromGitLab
-, fetchpatch
-, autoreconfHook
-, pkg-config
-, pcsclite
-, PCSC
-, xcbuild
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  fetchpatch,
+  autoreconfHook,
+  pkg-config,
+  pcsclite,
+  PCSC,
+  xcbuild,
 }:
 
 stdenv.mkDerivation rec {
@@ -29,23 +30,24 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional stdenv.hostPlatform.isDarwin xcbuild;
   buildInputs = if stdenv.hostPlatform.isDarwin then [ PCSC ] else [ pcsclite ];
 
-  patches = let
-    url = commit: "https://code.videolan.org/videolan/${pname}/-/commit/${commit}.diff";
-  in [
-    (fetchpatch {
-      name = "make-cli-pipes-work-1.patch";
-      url = url "0425184dbf3fdaf59854af5f530da88b2196a57b";
-      sha256 = "0ysm2jivpnqxz71vw1102616qxww2gx005i0c5lhi6jbajqsa1cd";
-    })
-    (fetchpatch {
-      name = "make-cli-pipes-work-2.patch";
-      url = url "cebabeab2bda065dca1c9f033b42d391be866d86";
-      sha256 = "1283kqv1r4rbaba0sv2hphkhcxgjkmh8ndlcd24fhx43nn63hd28";
-    })
-  ];
+  patches =
+    let
+      url = commit: "https://code.videolan.org/videolan/${pname}/-/commit/${commit}.diff";
+    in
+    [
+      (fetchpatch {
+        name = "make-cli-pipes-work-1.patch";
+        url = url "0425184dbf3fdaf59854af5f530da88b2196a57b";
+        sha256 = "0ysm2jivpnqxz71vw1102616qxww2gx005i0c5lhi6jbajqsa1cd";
+      })
+      (fetchpatch {
+        name = "make-cli-pipes-work-2.patch";
+        url = url "cebabeab2bda065dca1c9f033b42d391be866d86";
+        sha256 = "1283kqv1r4rbaba0sv2hphkhcxgjkmh8ndlcd24fhx43nn63hd28";
+      })
+    ];
 
-  buildFlags =
-    lib.optional stdenv.hostPlatform.isDarwin "pcsclite_CFLAGS=-I${PCSC}/Library/Frameworks/PCSC.framework/Headers";
+  buildFlags = lib.optional stdenv.hostPlatform.isDarwin "pcsclite_CFLAGS=-I${PCSC}/Library/Frameworks/PCSC.framework/Headers";
 
   meta = with lib; {
     description = "Sample implementation of the ARIB STD-B25 standard";
