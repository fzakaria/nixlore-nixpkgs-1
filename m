From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zenoh: add nixos test to tests
Date: Fri, 17 Jan 2025 12:08:24 +0000
Message-ID: <374523.patch.3606cbed0550@nixpkgs.nixlore.dev>
In-Reply-To: <374523@nixpkgs.nixlore.dev>
References: <374523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374523/commits/3606cbed055088be158edcfbf5268d035f354603
X-GitHub-Login: markuskowa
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
