From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.dunamai: 1.22.0 -> 1.23.0
Date: Thu, 30 Jan 2025 16:33:16 +0000
Message-ID: <378054.patch.0d9aa56bafbc@nixpkgs.nixlore.dev>
In-Reply-To: <378054@nixpkgs.nixlore.dev>
References: <378054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378054/commits/0d9aa56bafbc82133571199f44928d733ae85091
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mtkennerly/dunamai/compare/refs/tags/v1.22.0...v1.23.0

Changelog: https://github.com/mtkennerly/dunamai/blob/v1.23.0/CHANGELOG.md
---
 .../python-modules/dunamai/default.nix        | 38 ++++++++++---------
 1 file changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/dunamai/default.nix b/pkgs/development/python-modules/dunamai/default.nix
index 24e765cfb35b..105302ca0d3a 100644
--- a/pkgs/development/python-modules/dunamai/default.nix
+++ b/pkgs/development/python-modules/dunamai/default.nix
@@ -1,45 +1,47 @@
 {
   lib,
-  poetry-core,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
-  importlib-metadata,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
   packaging,
+
+  # tests
+  addBinToPathHook,
+  gitMinimal,
   pytestCheckHook,
-  git,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "dunamai";
-  version = "1.22.0";
+  version = "1.23.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "mtkennerly";
     repo = "dunamai";
     tag = "v${version}";
-    hash = "sha256-oOchPGBRHf3PT1Ynci56CF/eW4TkRVPV9inVNX2QQrk=";
+    hash = "sha256-JuW/VL8kfzz5mSXRHtrg/hHykgcewaQYfDuO2PALbWc=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [ packaging ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  dependencies = [ packaging ];
 
-  # needs to be able to run dunami from PATH
   preCheck = ''
-    export PATH=$PATH:$out/bin
-    export HOME=$(mktemp -d)
-
     git config --global user.email "nobody@example.com"
     git config --global user.name "Nobody"
   '';
 
   nativeCheckInputs = [
-    git
+    addBinToPathHook
+    gitMinimal
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   disabledTests = [
@@ -49,12 +51,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dunamai" ];
 
-  meta = with lib; {
+  meta = {
     description = "Dynamic version generation";
     mainProgram = "dunamai";
     homepage = "https://github.com/mtkennerly/dunamai";
     changelog = "https://github.com/mtkennerly/dunamai/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jmgilman ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jmgilman ];
   };
 }
