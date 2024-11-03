From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ant: add update script
Date: Sun, 03 Nov 2024 09:15:57 +0000
Message-ID: <353301.patch.b43cf9aaba28@nixpkgs.nixlore.dev>
In-Reply-To: <353301@nixpkgs.nixlore.dev>
References: <353301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353301/commits/b43cf9aaba2834621999f74ea5b0794ad49cb43c
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently only updates the main ant
package (and not the ant-contrib part
included in this derivation).
---
 pkgs/by-name/ap/apacheAnt/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apacheAnt/package.nix b/pkgs/by-name/ap/apacheAnt/package.nix
index 5e00d302ac4c..c29d1c4c6f62 100644
--- a/pkgs/by-name/ap/apacheAnt/package.nix
+++ b/pkgs/by-name/ap/apacheAnt/package.nix
@@ -1,4 +1,4 @@
-{ fetchurl, lib, stdenv, coreutils, makeWrapper }:
+{ fetchurl, lib, stdenv, coreutils, makeWrapper, gitUpdater }:
 
 stdenv.mkDerivation rec {
   pname = "ant";
@@ -78,6 +78,13 @@ stdenv.mkDerivation rec {
       chmod +x $out/bin/ant
     ''; # */
 
+  passthru = {
+    updateScript = gitUpdater {
+      rev-prefix = "rel/";
+      url = "https://gitbox.apache.org/repos/asf/ant";
+    };
+  };
+
   meta = {
     homepage = "https://ant.apache.org/";
     description = "Java-based build tool";
