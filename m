From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ubridge: add passthru.updateScript
Date: Sun, 22 Sep 2024 18:20:11 +0000
Message-ID: <343775.patch.f04bdba5275f@nixpkgs.nixlore.dev>
In-Reply-To: <343775@nixpkgs.nixlore.dev>
References: <343775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343775/commits/f04bdba5275f734e02ad988e582483364e48e114
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubridge/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ub/ubridge/package.nix b/pkgs/by-name/ub/ubridge/package.nix
index d52d32fa881f..1f78513def67 100644
--- a/pkgs/by-name/ub/ubridge/package.nix
+++ b/pkgs/by-name/ub/ubridge/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libpcap,
+  nix-update-script,
   testers,
   ubridge,
 }:
@@ -35,9 +36,12 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = ubridge;
-    command = "ubridge -v";
+  passthru = {
+    tests.version = testers.testVersion {
+      package = ubridge;
+      command = "ubridge -v";
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
