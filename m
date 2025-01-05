From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.niapy: 2.5.1 -> 2.5.2
Date: Sun, 05 Jan 2025 20:00:36 +0000
Message-ID: <371234.patch.97896bbe0b03@nixpkgs.nixlore.dev>
In-Reply-To: <371234@nixpkgs.nixlore.dev>
References: <371234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371234/commits/97896bbe0b03bafb2e07082c15afec5eb5467447
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/niapy/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/niapy/default.nix b/pkgs/development/python-modules/niapy/default.nix
index 67a1937bd016..2550bcc78ac9 100644
--- a/pkgs/development/python-modules/niapy/default.nix
+++ b/pkgs/development/python-modules/niapy/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "niapy";
-  version = "2.5.1";
+  version = "2.5.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "NiaOrg";
     repo = "NiaPy";
     tag = "v${version}";
-    hash = "sha256-+5tXwubKdhkcv5NjO/DglK+WJfsJ3AzVx/Y/byDBmGo=";
+    hash = "sha256-8hKT0WxnJijm22w4DkzicvtikaTL/mL3VhQX/WVHL58=";
   };
 
   build-system = [ poetry-core ];
@@ -35,6 +35,10 @@ buildPythonPackage rec {
     pandas
   ];
 
+  pythonRelaxDeps = [
+    "numpy"
+  ];
+
   nativeCheckInputs = [
     pytest7CheckHook
     pytest-xdist
