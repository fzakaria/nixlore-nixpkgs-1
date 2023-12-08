From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] darwin."10.13.6": Override the scope
Date: Fri, 08 Dec 2023 22:31:14 +0000
Message-ID: <273016.patch.46d28cb5993a@nixpkgs.nixlore.dev>
In-Reply-To: <273016@nixpkgs.nixlore.dev>
References: <273016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273016/commits/46d28cb5993a0762461157c413ba96514fee364e
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Releases with dependencies on other releases, e.g., libresolv depends on
Libinfo, mDNSResponder and configdHeaders, were getting those releases
from pkgs.darwin rather than pkgs.darwin."10.13.6". By making the scope
of callPackage overridable we can manipulate which packages are used to
supply dependencies.
---
 .../darwin/apple-source-releases/default.nix  | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index c3b0d3647c7d..17cd2b58ef37 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -221,13 +221,23 @@ let
   macosPackages_11_0_1 = import ./macos-11.0.1.nix { inherit applePackage'; };
   developerToolsPackages_11_3_1 = import ./developer-tools-11.3.1.nix { inherit applePackage'; };
 
-  applePackage' = namePath: version: sdkName: sha256:
+  applePackage'' =
+    extra: namePath: version: sdkName: sha256:
     let
       pname = builtins.head (lib.splitString "/" namePath);
       appleDerivation' = stdenv: appleDerivation'' stdenv pname version sdkName sha256;
       appleDerivation = appleDerivation' stdenv;
-      callPackage = self.newScope { inherit appleDerivation' appleDerivation; python3 = pkgs.buildPackages.python3Minimal; };
-    in callPackage (./. + "/${namePath}");
+      callPackage = self.newScope (
+        {
+          inherit appleDerivation' appleDerivation;
+          python3 = pkgs.buildPackages.python3Minimal;
+        }
+        // extra
+      );
+    in
+    callPackage (./. + "/${namePath}");
+
+  applePackage' = applePackage'' { };
 
   applePackage = namePath: sdkName: sha256: let
     pname = builtins.head (lib.splitString "/" namePath);
@@ -327,8 +337,12 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
     "10.13.6" =
       let
         applePackageMapping =
-          namePath: version: sdkName: sha256:
-          applePackage' ({ }."${namePath}" or namePath) version sdkName sha256;
+          namePath:
+          applePackage''
+            # Have packages depend on each other
+            # rather than previous versions.
+            self."10.13.6"
+            { }."${namePath}" or namePath;
       in
       import ./macos-10.13.6.nix { applePackage' = applePackageMapping; };
 }
