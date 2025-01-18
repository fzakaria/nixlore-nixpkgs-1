From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] zenoh: add nixos test to tests
Date: Sat, 18 Jan 2025 19:16:28 +0000
Message-ID: <374868.patch.b6052edd5674@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/b6052edd567418cdf475a6f116a4d31213a56a88
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh/package.nix b/pkgs/by-name/ze/zenoh/package.nix
index 2824e414cd6d..622acf3e180e 100644
--- a/pkgs/by-name/ze/zenoh/package.nix
+++ b/pkgs/by-name/ze/zenoh/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nixosTests,
   testers,
   zenoh,
 }:
@@ -33,9 +34,12 @@ rustPlatform.buildRustPackage rec {
 
   doCheck = false;
 
-  passthru.tests.version = testers.testVersion {
-    package = zenoh;
-    version = "v" + version;
+  passthru.tests = {
+    version = testers.testVersion {
+      package = zenoh;
+      version = "v" + version;
+    };
+    zenohd = nixosTests.zenohd;
   };
 
   meta = {
