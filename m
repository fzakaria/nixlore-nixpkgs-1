From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ant: add update script
Date: Mon, 18 Nov 2024 06:11:57 +0000
Message-ID: <356880.patch.e7b8e2b9145e@nixpkgs.nixlore.dev>
In-Reply-To: <356880@nixpkgs.nixlore.dev>
References: <356880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356880/commits/e7b8e2b9145e14a8d3c834cd3c2062a179ba3f26
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently only updates the main ant
package (and not the ant-contrib part
included in this derivation).

(cherry picked from commit b43cf9aaba2834621999f74ea5b0794ad49cb43c)
---
 pkgs/by-name/ap/apacheAnt/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apacheAnt/package.nix b/pkgs/by-name/ap/apacheAnt/package.nix
index 883163d00c42..70ba6d96d89d 100644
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
