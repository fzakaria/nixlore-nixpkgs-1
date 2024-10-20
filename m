From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] birdwatcher: add updateScript
Date: Sun, 20 Oct 2024 14:48:53 +0000
Message-ID: <350032.patch.e69a5a04b80b@nixpkgs.nixlore.dev>
In-Reply-To: <350032@nixpkgs.nixlore.dev>
References: <350032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350032/commits/e69a5a04b80b7d342c6900129c0900a97fbf98e9
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/birdwatcher/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/birdwatcher/package.nix b/pkgs/by-name/bi/birdwatcher/package.nix
index 3afde5683c3a..9e2d04f2f7e1 100644
--- a/pkgs/by-name/bi/birdwatcher/package.nix
+++ b/pkgs/by-name/bi/birdwatcher/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   nixosTests,
+  gitUpdater,
 }:
 
 buildGoModule rec {
@@ -20,8 +21,12 @@ buildGoModule rec {
 
   deleteVendor = true;
 
-  passthru.tests = {
-    inherit (nixosTests) birdwatcher;
+  passthru = {
+    tests = {
+      inherit (nixosTests) birdwatcher;
+    };
+
+    updateScript = gitUpdater { };
   };
 
   meta = {
