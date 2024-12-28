From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.busylight-for-humans: 0.32.0 -> 0.33.0
Date: Sat, 28 Dec 2024 10:26:16 +0000
Message-ID: <368781.patch.73f9b16d4ff6@nixpkgs.nixlore.dev>
In-Reply-To: <368781@nixpkgs.nixlore.dev>
References: <368781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368781/commits/73f9b16d4ff6a304033d81fb158651bd2a5d2503
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JnyJny/busylight/compare/0.32.0...0.33.0

Changelog: https://github.com/JnyJny/busylight/releases/tag/0.33.0
---
 .../busylight-for-humans/default.nix          | 35 +++++++++----------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/busylight-for-humans/default.nix b/pkgs/development/python-modules/busylight-for-humans/default.nix
index 6882416b57c8..e4e9fd2337fc 100644
--- a/pkgs/development/python-modules/busylight-for-humans/default.nix
+++ b/pkgs/development/python-modules/busylight-for-humans/default.nix
@@ -1,40 +1,35 @@
 {
   lib,
+  bitvector-for-humans,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
-  poetry-core,
-  pytestCheckHook,
-  pytest-mock,
-  bitvector-for-humans,
   hidapi,
   loguru,
+  poetry-core,
   pyserial,
+  pytest-mock,
+  pytestCheckHook,
+  pythonOlder,
   typer,
   webcolors,
 }:
+
 buildPythonPackage rec {
   pname = "busylight-for-humans";
-  version = "0.32.0";
+  version = "0.33.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.8";
+
   src = fetchFromGitHub {
     owner = "JnyJny";
     repo = "busylight";
-    rev = version;
-    hash = "sha256-rdgkTk9x3bO5H01Bo2yOGIIxkoLv1k7kkJidJu/1HDQ=";
+    tag = version;
+    hash = "sha256-gwhN8aFwxRdA6fPuCDVdBJ8yl8Zq6DAfSRW88Yk7IUk=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # https://github.com/JnyJny/busylight/pull/369
-      name = "fix-poetry-core.patch";
-      url = "https://github.com/helsinki-systems/busylight/commit/74ca283e2250564f422d904ece1b9ab0dd9a8f6c.patch";
-      hash = "sha256-eif9ycSYL8ZpXsvNCOHDJlpj12oauyzlMKUScZMzllc=";
-    })
-  ];
-
   build-system = [ poetry-core ];
+
   dependencies = [
     bitvector-for-humans
     hidapi
@@ -43,6 +38,7 @@ buildPythonPackage rec {
     typer
     webcolors
   ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mock
@@ -58,10 +54,11 @@ buildPythonPackage rec {
   '';
 
   meta = with lib; {
+    description = "Control USB connected presence lights from multiple vendors via the command-line or web API";
     homepage = "https://github.com/JnyJny/busylight";
-    description = "Control USB connected presence lights from multiple vendors via the command-line or web API.";
-    mainProgram = "busylight";
+    changelog = "https://github.com/JnyJny/busylight/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = teams.helsinki-systems.members;
+    mainProgram = "busylight";
   };
 }
