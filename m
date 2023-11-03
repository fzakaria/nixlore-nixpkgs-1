From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karma: 0.115 -> 0.119
Date: Fri, 03 Nov 2023 09:02:16 +0000
Message-ID: <265185.patch.886193573701@nixpkgs.nixlore.dev>
In-Reply-To: <265185@nixpkgs.nixlore.dev>
References: <265185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265185/commits/8861935737010cc9357964f843facbd992675932
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/karma/default.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/monitoring/karma/default.nix b/pkgs/servers/monitoring/karma/default.nix
index c27bffa3598f..5cc1bb8312c9 100644
--- a/pkgs/servers/monitoring/karma/default.nix
+++ b/pkgs/servers/monitoring/karma/default.nix
@@ -1,29 +1,30 @@
 { lib
-, stdenv
 , buildGoModule
 , fetchFromGitHub
 , fetchNpmDeps
 , nixosTests
 , nodejs
 , npmHooks
+, testers
+, karma
 }:
 
 buildGoModule rec {
   pname = "karma";
-  version = "0.115";
+  version = "0.119";
 
   src = fetchFromGitHub {
     owner = "prymitive";
     repo = "karma";
     rev = "v${version}";
-    hash = "sha256-SW/nmJcSk/LmoKLuD5stsSaRGaJctl6hVSODNCT9i64=";
+    hash = "sha256-7+N1+puypKptWf24tyhB/1s8xQpmuinIadj2leFJth8=";
   };
 
-  vendorHash = "sha256-Y55AaB8KRV+Tq/Trg1BOOwziyt+yJ2b3iVYA6bDebQY=";
+  vendorHash = "sha256-f1eaGTHMQGNyDec62Ddp1gx3l2kvOXYqZ4O/6dvsiAQ=";
 
   npmDeps = fetchNpmDeps {
     src = "${src}/ui";
-    hash = "sha256-/L+eU0xwaopL2im9epiZiZ23dUqJ+3OwhWw/rIZC6hI=";
+    hash = "sha256-DHqb5XAdrpgGu8qST6s/F9tnEOApTXLe1MJuJMe7398=";
   };
 
   npmRoot = "ui";
@@ -57,14 +58,21 @@ buildGoModule rec {
     install -Dm 755 ./karma $out/bin/karma
   '';
 
-  passthru.tests.karma = nixosTests.karma;
+  passthru.tests = {
+    karma = nixosTests.karma;
+    version = testers.testVersion {
+      version = "v${version}";
+      package = karma;
+      command = "karma --version";
+    };
+  };
 
   meta = with lib; {
     changelog = "https://github.com/prymitive/karma/blob/${src.rev}/CHANGELOG.md";
     description = "Alert dashboard for Prometheus Alertmanager";
-    mainProgram = "karma";
     homepage = "https://karma-dashboard.io/";
     license = licenses.asl20;
     maintainers = with maintainers; [ nukaduka ];
+    mainProgram = "karma";
   };
 }
