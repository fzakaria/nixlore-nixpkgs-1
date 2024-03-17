From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] thrift: add passthru.{tests.version,updateScript}
Date: Sun, 17 Mar 2024 21:59:34 +0000
Message-ID: <296770.patch.356573dd4fef@nixpkgs.nixlore.dev>
In-Reply-To: <296770@nixpkgs.nixlore.dev>
References: <296770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296770/commits/356573dd4fefdd10434dcccb6946d800fa361890
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/thrift/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/thrift/default.nix b/pkgs/development/libraries/thrift/default.nix
index 7995a3fe1699..d7c5fcd38ed3 100644
--- a/pkgs/development/libraries/thrift/default.nix
+++ b/pkgs/development/libraries/thrift/default.nix
@@ -11,15 +11,16 @@
 , pkg-config
 , bison
 , flex
+, nix-update-script
+, testers
 , static ? stdenv.hostPlatform.isStatic
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "thrift";
   version = "0.18.1";
 
-  src = fetchurl {
-    url = "https://archive.apache.org/dist/thrift/${version}/${pname}-${version}.tar.gz";
+    url = "https://archive.apache.org/dist/thrift/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
     hash = "sha256-BMbxDl14jKeOE+4u8NIVLHsHDAr1VIPWuULinP8pZyY=";
   };
 
@@ -136,6 +137,14 @@ stdenv.mkDerivation rec {
 
   enableParallelChecking = false;
 
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "thrift -version";
+    };
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Library for scalable cross-language services";
     mainProgram = "thrift";
@@ -144,4 +153,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ bjornfor ];
   };
-}
+})
