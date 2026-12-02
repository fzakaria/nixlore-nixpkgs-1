From: "Eamon Caton" <eamon@cy2sec.comm.eng.osaka-u.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] isabelle-components.isabelle-linter: fix 2026-upgrade-caused application bundle woes
Date: Wed, 02 Dec 2026 22:02:44 +0000
Message-ID: <596822.patch.eb9fc3572c3c@nixpkgs.nixlore.dev>
In-Reply-To: <596822@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822/commits/eb9fc3572c3c777951496108b7a27a5aa85eb179
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/components/isabelle-linter.nix | 2 +-
 pkgs/by-name/is/isabelle/package.nix                    | 9 ++++++---
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
index de0b51b1901d..394cb7d1a36a 100644
--- a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
+++ b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   installPhase = ''
-    dir=$out/share/Isabelle${isabelle.version}/contrib/${finalAttrs.pname}-${finalAttrs.version}
+    dir=$out/${isabelle.homeDir}/contrib/${finalAttrs.pname}-${finalAttrs.version}
     mkdir -p $dir
     cp -r * $dir/
   '';
diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 7fddf6448c47..9dd5ea66b2eb 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -322,6 +322,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
+    homeDir =
+      "share/${finalAttrs.dirname}"
+      + lib.optionalString stdenv.hostPlatform.isDarwin "/Contents/Resources";
     tests.linter = callPackage ./tests/linter.nix { isabelle = finalAttrs.finalPackage; };
     inherit platform;
     vampire = vampire';
@@ -331,7 +334,7 @@ stdenv.mkDerivation (finalAttrs: {
       f:
       let
         isabelle = finalAttrs.finalPackage;
-        base = "$out/share/${isabelle.dirname}";
+        base = "$out/${isabelle.homeDir}";
         components = f isabelle-components;
       in
       symlinkJoin {
@@ -343,9 +346,9 @@ stdenv.mkDerivation (finalAttrs: {
 
           cd ${base}
           rm bin/*
-          cp ${isabelle}/share/${isabelle.dirname}/bin/* bin/
+          cp ${isabelle}/${isabelle.homeDir}/bin/* bin/
           rm etc/components
-          cat ${isabelle}/share/${isabelle.dirname}/etc/components > etc/components
+          cat ${isabelle}/${isabelle.homeDir}/etc/components > etc/components
 
           export HOME=$TMP
           bin/isabelle install $out/bin
