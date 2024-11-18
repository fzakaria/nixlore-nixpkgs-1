From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ant: add update script
Date: Mon, 18 Nov 2024 06:11:40 +0000
Message-ID: <356879.patch.bf1e0f139e3f@nixpkgs.nixlore.dev>
In-Reply-To: <356879@nixpkgs.nixlore.dev>
References: <356879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356879/commits/bf1e0f139e3f3a78f1f59761ec85bbb5f90b7207
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently only updates the main ant
package (and not the ant-contrib part
included in this derivation).

(cherry picked from commit b43cf9aaba2834621999f74ea5b0794ad49cb43c)
---
 .../tools/build-managers/apache-ant/default.nix          | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/apache-ant/default.nix b/pkgs/development/tools/build-managers/apache-ant/default.nix
index 9e3ff98f285d..d85bc0c3b13c 100644
--- a/pkgs/development/tools/build-managers/apache-ant/default.nix
+++ b/pkgs/development/tools/build-managers/apache-ant/default.nix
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
     description = "A Java-based build tool";
