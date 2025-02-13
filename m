From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mint: modernize
Date: Thu, 13 Feb 2025 11:43:01 +0000
Message-ID: <381728.patch.5f13954522a9@nixpkgs.nixlore.dev>
In-Reply-To: <381728@nixpkgs.nixlore.dev>
References: <381728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381728/commits/5f13954522a996ae79da274a6e6b81bce5f60a3a
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mint/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/mint/default.nix b/pkgs/development/compilers/mint/default.nix
index 62e19008d468..41711f6c1e2c 100644
--- a/pkgs/development/compilers/mint/default.nix
+++ b/pkgs/development/compilers/mint/default.nix
@@ -6,8 +6,8 @@
 }:
 
 crystal.buildCrystalPackage rec {
-  version = "0.19.0";
   pname = "mint";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "mint-lang";
@@ -29,12 +29,11 @@ crystal.buildCrystalPackage rec {
     export HOME=$(mktemp -d)
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Refreshing language for the front-end web";
     mainProgram = "mint";
     homepage = "https://www.mint-lang.com/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ manveru ];
-    broken = lib.versionOlder crystal.version "1.0";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ manveru ];
   };
 }
