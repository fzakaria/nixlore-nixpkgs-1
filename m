From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rss-bridge: Run update checker on it
Date: Mon, 07 Oct 2024 18:13:31 +0000
Message-ID: <347146.patch.9328eb7b4bca@nixpkgs.nixlore.dev>
In-Reply-To: <347146@nixpkgs.nixlore.dev>
References: <347146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347146/commits/9328eb7b4bcad274de24dc0b194011025f4f4b20
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub Releases of rss-bridge are automatically the right target.
https://github.com/RSS-Bridge/rss-bridge/releases
---
 pkgs/servers/web-apps/rss-bridge/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/rss-bridge/default.nix b/pkgs/servers/web-apps/rss-bridge/default.nix
index 34296541fdf5..6d5be6e40233 100644
--- a/pkgs/servers/web-apps/rss-bridge/default.nix
+++ b/pkgs/servers/web-apps/rss-bridge/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, nixosTests }:
+{ stdenv, lib, fetchFromGitHub, nixosTests, nix-update-script }:
 
 stdenv.mkDerivation rec {
   pname = "rss-bridge";
@@ -16,8 +16,11 @@ stdenv.mkDerivation rec {
     cp -R ./* $out
   '';
 
-  passthru.tests = {
-    basic-functionality = nixosTests.rss-bridge;
+  passthru = {
+    tests = {
+      basic-functionality = nixosTests.rss-bridge;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
