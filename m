From: "Patrick Widmer" <patrick.widmer@ergon.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbang: add support for custom extra packages
Date: Fri, 21 Feb 2025 20:43:57 +0000
Message-ID: <384039.patch.2c92c54eee33@nixpkgs.nixlore.dev>
In-Reply-To: <384039@nixpkgs.nixlore.dev>
References: <384039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384039/commits/2c92c54eee335f9839b6990b1a3f931169f6adeb
X-GitHub-Login: patwid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jb/jbang/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/jb/jbang/package.nix b/pkgs/by-name/jb/jbang/package.nix
index d96d1669e926..715f72d5df44 100644
--- a/pkgs/by-name/jb/jbang/package.nix
+++ b/pkgs/by-name/jb/jbang/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   coreutils,
   curl,
+  extraPackages ? [ ],
 }:
 
 stdenv.mkDerivation rec {
@@ -26,12 +27,15 @@ stdenv.mkDerivation rec {
     wrapProgram $out/bin/jbang \
       --set JAVA_HOME ${jdk} \
       --set PATH ${
-        lib.makeBinPath [
-          (placeholder "out")
-          coreutils
-          jdk
-          curl
-        ]
+        lib.makeBinPath (
+          [
+            (placeholder "out")
+            coreutils
+            jdk
+            curl
+          ]
+          ++ extraPackages
+        )
       }
     runHook postInstall
   '';
