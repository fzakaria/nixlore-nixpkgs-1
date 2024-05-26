From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] bashInteractive: remove CC reference
Date: Sun, 26 May 2024 19:09:51 +0000
Message-ID: <314920.patch.380f165975cb@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920/commits/380f165975cbf2607586eda30751fa4b5f34dca5
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/5.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index b2167b9ef7fa..2f4cb5aacbcb 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -5,6 +5,7 @@
 , updateAutotoolsGnuConfigScriptsHook
 , bison
 , util-linux
+, removeReferencesTo
 
   # patch for cygwin requires readline support
 , interactive ? stdenv.isCygwin
@@ -100,6 +101,7 @@ stdenv.mkDerivation rec {
   # Note: Bison is needed because the patches above modify parse.y.
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook bison ]
+    ++ lib.optional interactive removeReferencesTo
     ++ lib.optional withDocs texinfo
     ++ lib.optional stdenv.hostPlatform.isDarwin stdenv.cc.bintools;
 
@@ -123,8 +125,8 @@ stdenv.mkDerivation rec {
   postFixup =
     if interactive
     then ''
-      substituteInPlace "$out/bin/bashbug" \
-        --replace '#!/bin/sh' "#!$out/bin/bash"
+      remove-references-to -t "$NIX_CC" -- "$out"/bin/bashbug
+      HOST_PATH=$out/bin patchShebangs --host -- "$out"/bin/bashbug
     ''
     # most space is taken by locale data
     else ''
