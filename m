From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/36] isobiscuit: version 0.3.13
Date: Mon, 17 Mar 2025 13:58:20 +0000
Message-ID: <390678.patch.d5e410e39305@nixpkgs.nixlore.dev>
In-Reply-To: <390678@nixpkgs.nixlore.dev>
References: <390678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390678/commits/d5e410e393053dae577ba70728577dc161419ff0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isobiscuit/package.nix           | 9 ++++++++-
 pkgs/tools/virtualization/isobiscuit/default.nix | 9 ++++++++-
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index e8cd6093ae5a..4567e44ccd50 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -15,15 +15,22 @@ buildPythonPackage rec {
     sha256 = "03ivhmh9ikc51mi2547m0my2fvgicgnnc40lqjgc8g276imfhq13";
   };
 
+  format = "pyproject";
+
+  nativeBuildInputs = with python3Packages; [
+    poetry-core
+    hatchling
+  ];
+
   propagatedBuildInputs = with python3Packages; [
     requests
     pyyaml
     colorama
-    poetry-core
   ];
 
   meta = with lib; {
     description = "IsoBiscuit is a tool for virtualization, where processes are running in biscuits.";
+    homepage = "https://github.com/isobiscuit/isobiscuit";
     license = licenses.asl20;
     maintainers = with maintainers; [ trollmii ];
   };
diff --git a/pkgs/tools/virtualization/isobiscuit/default.nix b/pkgs/tools/virtualization/isobiscuit/default.nix
index e8cd6093ae5a..4567e44ccd50 100644
--- a/pkgs/tools/virtualization/isobiscuit/default.nix
+++ b/pkgs/tools/virtualization/isobiscuit/default.nix
@@ -15,15 +15,22 @@ buildPythonPackage rec {
     sha256 = "03ivhmh9ikc51mi2547m0my2fvgicgnnc40lqjgc8g276imfhq13";
   };
 
+  format = "pyproject";
+
+  nativeBuildInputs = with python3Packages; [
+    poetry-core
+    hatchling
+  ];
+
   propagatedBuildInputs = with python3Packages; [
     requests
     pyyaml
     colorama
-    poetry-core
   ];
 
   meta = with lib; {
     description = "IsoBiscuit is a tool for virtualization, where processes are running in biscuits.";
+    homepage = "https://github.com/isobiscuit/isobiscuit";
     license = licenses.asl20;
     maintainers = with maintainers; [ trollmii ];
   };
