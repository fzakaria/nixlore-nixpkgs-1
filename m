From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.rdkit: 2023.09.5 -> 2024.03.6
Date: Sat, 19 Oct 2024 05:07:45 +0000
Message-ID: <349694.patch.7f1fafe239a1@nixpkgs.nixlore.dev>
In-Reply-To: <349694@nixpkgs.nixlore.dev>
References: <349694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349694/commits/7f1fafe239a1e81155d41074549eadaa8c81068c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rdkit/rdkit/compare/Release_2023_09_5...Release_2024_03_6
---
 pkgs/development/python-modules/rdkit/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index 248f212f0abe..fa9b35f3f5fd 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -30,8 +30,8 @@ let
     yaehmop = fetchFromGitHub {
       owner = "greglandrum";
       repo = "yaehmop";
-      rev = "v2023.03.1";
-      hash = "sha256-K9//cDN69U4sLETfIZq9NUaBE3RXOReH53qfiCzutqM=";
+      rev = "v2024.03.1";
+      hash = "sha256-rhR7Ev+9Fk/Ks7R2x2SjWu1L/48a4zHDHUBohx1Dw/M=";
     };
     freesasa = fetchFromGitHub {
       owner = "mittinatten";
@@ -40,10 +40,11 @@ let
       hash = "sha256-7E+imvfDAJFnXQRWb5hNaSu+Xrf9NXeIKc9fl+o3yHQ=";
     };
   };
+  boost' = boost.override { enableNumpy = true; };
 in
 buildPythonPackage rec {
   pname = "rdkit";
-  version = "2023.09.5";
+  version = "2024.03.6";
   pyproject = false;
 
   src =
@@ -54,7 +55,7 @@ buildPythonPackage rec {
       owner = pname;
       repo = pname;
       rev = "Release_${versionTag}";
-      hash = "sha256-ZYNAHNBHQPx8rBJSvEWFEpdSpYyXcoqJ+nBA7tpHwQs=";
+      hash = "sha256-C9W4hYRO0CRqp3g1sDbVvBWef0ZFxNg5Y9abHI+ixn0=";
     };
 
   unpackPhase = ''
@@ -81,7 +82,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
-    boost
+    boost'
     cairo
     catch2_3
   ] ++ lib.optionals (stdenv.system == "x86_64-darwin") [ memorymappingHook ];
