From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] photofield: add passthru.tests.version
Date: Sun, 26 Nov 2023 00:05:17 +0000
Message-ID: <270015.patch.b2a773d65274@nixpkgs.nixlore.dev>
In-Reply-To: <270015@nixpkgs.nixlore.dev>
References: <270015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270015/commits/b2a773d652746670964fe9548dec73d7295f96f5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 469d56aedd90ae57d46b289e7250be122b51f46c)
---
 pkgs/servers/photofield/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/photofield/default.nix b/pkgs/servers/photofield/default.nix
index 2ea4738d3e5a..da28c695db16 100644
--- a/pkgs/servers/photofield/default.nix
+++ b/pkgs/servers/photofield/default.nix
@@ -5,6 +5,8 @@
 , makeWrapper
 , exiftool
 , ffmpeg
+, testers
+, photofield
 }:
 
 let
@@ -61,6 +63,11 @@ buildGoModule rec {
       --prefix PATH : "${lib.makeBinPath [exiftool ffmpeg]}"
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = photofield;
+    command = "photofield -version";
+  };
+
   meta = with lib; {
     description = "Experimental fast photo viewer";
     homepage = "https://github.com/SmilyOrg/photofield";
