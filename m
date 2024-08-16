From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wstunnel: add updateScript
Date: Fri, 16 Aug 2024 18:58:26 +0000
Message-ID: <335185.patch.bbcc6a0f6c4d@nixpkgs.nixlore.dev>
In-Reply-To: <335185@nixpkgs.nixlore.dev>
References: <335185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335185/commits/bbcc6a0f6c4d5b5d2cd1cc4e45982adc71513324
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wstunnel/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix
index 48e31c50374c..9b9e3f3496e3 100644
--- a/pkgs/by-name/ws/wstunnel/package.nix
+++ b/pkgs/by-name/ws/wstunnel/package.nix
@@ -5,6 +5,7 @@
   testers,
   wstunnel,
   nixosTests,
+  nix-update-script,
 }:
 
 let
@@ -29,9 +30,12 @@ rustPlatform.buildRustPackage {
     "--skip=tcp::tests::test_proxy_connection"
   ];
 
-  passthru.tests = {
-    version = testers.testVersion { package = wstunnel; };
-    nixosTest = nixosTests.wstunnel;
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      version = testers.testVersion { package = wstunnel; };
+      nixosTest = nixosTests.wstunnel;
+    };
   };
 
   meta = {
