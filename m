From: "Yingchi Long" <i@lyc.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fixup all-packages.nix
Date: Mon, 10 Jun 2024 02:24:34 +0000
Message-ID: <318673.patch.12521e72345b@nixpkgs.nixlore.dev>
In-Reply-To: <318673@nixpkgs.nixlore.dev>
References: <318673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318673/commits/12521e72345b0908035f90b7921f43c8fee02660
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 42e3111809f0..27e68ad2eb7d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35246,20 +35246,27 @@ with pkgs;
 
   vsce = callPackage ../development/tools/vsce { };
 
-  vscode = callPackage ../applications/editors/vscode/vscode.nix { };
-  vscode-fhs = vscode.fhs;
-  vscode-fhsWithPackages = vscode.fhsWithPackages;
+  inherit ({
+    vscode = callPackage ../applications/editors/vscode/vscode.nix { };
+    vscode-fhs = vscode.fhs;
+    vscode-fhsWithPackages = vscode.fhsWithPackages;
 
-  vscode-with-extensions = callPackage ../applications/editors/vscode/with-extensions.nix { };
+    vscode-with-extensions = callPackage ../applications/editors/vscode/with-extensions.nix { };
 
-  vscode-utils = callPackage ../applications/editors/vscode/extensions/vscode-utils.nix { };
+    vscode-utils = callPackage ../applications/editors/vscode/extensions/vscode-utils.nix { };
 
-  vscode-extensions = recurseIntoAttrs (callPackage ../applications/editors/vscode/extensions { });
+    vscode-extensions = recurseIntoAttrs (callPackage ../applications/editors/vscode/extensions { });
 
-  vscodium = callPackage ../applications/editors/vscode/vscodium.nix { };
-  vscode-oss = callPackage ../applications/editors/vscode/vscode-oss.nix { };
-  vscodium-fhs = vscodium.fhs;
-  vscodium-fhsWithPackages = vscodium.fhsWithPackages;
+    vscodium = callPackage ../applications/editors/vscode/vscodium.nix { };
+    vscode-oss = callPackage ../applications/editors/vscode/vscode-oss.nix { };
+    vscodium-fhs = vscodium.fhs;
+    vscodium-fhsWithPackages = vscodium.fhsWithPackages;
+  })
+  vscode vschde-fhs vscode-fhsWithPackages vscode-with-extensions
+  vscode-utils
+  vscode-extensions
+  vscodium vscodium-fhs vscodium-fhsWithPackages
+  vscode-oss;
 
   openvscode-server = callPackage ../servers/openvscode-server {
     nodejs = nodejs_18;
