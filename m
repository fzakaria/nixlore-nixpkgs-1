From: "Pim Kunis" <pim@kunis.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gatus: add nixosTest
Date: Sat, 09 Mar 2024 10:02:19 +0000
Message-ID: <294469.patch.7d68a055b9ce@nixpkgs.nixlore.dev>
In-Reply-To: <294469@nixpkgs.nixlore.dev>
References: <294469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294469/commits/7d68a055b9ce74484d0de474ac6c44d0bfb25afe
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gatus/package.nix | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ga/gatus/package.nix b/pkgs/by-name/ga/gatus/package.nix
index b903c818cabf..10ff2d736574 100644
--- a/pkgs/by-name/ga/gatus/package.nix
+++ b/pkgs/by-name/ga/gatus/package.nix
@@ -1,4 +1,9 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
 
 buildGoModule rec {
   pname = "gatus";
@@ -15,12 +20,15 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
-  meta = with lib;
-    {
-      description = "Automated developer-oriented status page";
-      homepage = "https://gatus.io";
-      license = licenses.asl20;
-      maintainers = with maintainers; [ undefined-moe ];
-      mainProgram = "gatus";
-    };
+  passthru.tests = {
+    inherit (nixosTests) gatus;
+  };
+
+  meta = with lib; {
+    description = "Automated developer-oriented status page";
+    homepage = "https://gatus.io";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ undefined-moe ];
+    mainProgram = "gatus";
+  };
 }
