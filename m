From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sozu: Added nixosTests to passthru.tests
Date: Fri, 07 Jun 2024 17:32:58 +0000
Message-ID: <318057.patch.7b0f4b88b822@nixpkgs.nixlore.dev>
In-Reply-To: <318057@nixpkgs.nixlore.dev>
References: <318057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318057/commits/7b0f4b88b8223517ef660094661d9f1a952013b9
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sozu/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sozu/default.nix b/pkgs/servers/sozu/default.nix
index 6ce075dd5add..43d08c7b8d85 100644
--- a/pkgs/servers/sozu/default.nix
+++ b/pkgs/servers/sozu/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , darwin
 , protobuf
+, nixosTests
 , nix-update-script
 , testers
 , sozu
@@ -30,12 +31,15 @@ rustPlatform.buildRustPackage rec {
   doCheck = false;
 
   passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = sozu;
-      command = "sozu --version";
-      version = "${version}";
+    tests = {
+      inherit (nixosTests) sozu;
+      version = testers.testVersion {
+        package = sozu;
+        command = "sozu --version";
+        version = "${version}";
+      };
     };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
