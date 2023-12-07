From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pcsctools: add passthru.tests.version
Date: Thu, 07 Dec 2023 19:27:16 +0000
Message-ID: <272745.patch.9a618e439f9d@nixpkgs.nixlore.dev>
In-Reply-To: <272745@nixpkgs.nixlore.dev>
References: <272745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272745/commits/9a618e439f9d9036236bd14c85e5a74204799267
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsctools/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/pcsctools/default.nix b/pkgs/tools/security/pcsctools/default.nix
index 05565128dd05..23a5dd20a402 100644
--- a/pkgs/tools/security/pcsctools/default.nix
+++ b/pkgs/tools/security/pcsctools/default.nix
@@ -13,17 +13,18 @@
 , wget
 , coreutils
 , perlPackages
+, testers
 , nix-update-script
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pcsc-tools";
   version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "LudovicRousseau";
-    repo = pname;
-    rev = "refs/tags/${version}";
+    repo = "pcsc-tools";
+    rev = "refs/tags/${finalAttrs.version}";
     hash = "sha256-tTeSlS1ncpdIaoJsSVgm3zSCogP6S8zlA9hRFocZ/R4=";
   };
 
@@ -73,7 +74,13 @@ stdenv.mkDerivation rec {
     install -Dm444 -t $out/share/pcsc smartcard_list.txt
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "pcsc_scan -V";
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = with lib; {
     description = "Tools used to test a PC/SC driver, card or reader";
@@ -82,4 +89,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ peterhoeg ];
     platforms = platforms.linux;
   };
-}
+})
