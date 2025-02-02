From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tradfri: refactor and fix pydantic 2 compat
Date: Sun, 02 Feb 2025 14:37:14 +0000
Message-ID: <378839.patch.09a045c065f1@nixpkgs.nixlore.dev>
In-Reply-To: <378839@nixpkgs.nixlore.dev>
References: <378839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378839/commits/09a045c065f1231bcf3b9c244f52d09292185b41
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytradfri/default.nix      | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytradfri/default.nix b/pkgs/development/python-modules/pytradfri/default.nix
index cfbcc21fc6cb..ab7772360d65 100644
--- a/pkgs/development/python-modules/pytradfri/default.nix
+++ b/pkgs/development/python-modules/pytradfri/default.nix
@@ -3,6 +3,8 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  fetchpatch2,
+  setuptools,
   aiocoap,
   dtlssocket,
   pydantic,
@@ -12,7 +14,7 @@
 buildPythonPackage rec {
   pname = "pytradfri";
   version = "13.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
@@ -23,7 +25,18 @@ buildPythonPackage rec {
     hash = "sha256-CWv3ebDulZuiFP+nJ2Xr7U/HTDFTqA9VYC0USLkpWR0=";
   };
 
-  propagatedBuildInputs = [ pydantic ];
+  patches = [
+    (fetchpatch2 {
+      name = "pydantic2-compat.patch";
+      url = "https://github.com/home-assistant-libs/pytradfri/commit/ecd099837a0b4538a56301af6260fddde77fbbb1.patch";
+      excludes = [ "requirements.txt" ];
+      hash = "sha256-QsvBTB9evKyE1fcfDaB0SN21kHmNmLgGPs3GJHHsMJc=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pydantic ];
 
   optional-dependencies = {
     async = [
@@ -42,7 +55,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/home-assistant-libs/pytradfri/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ dotlambda ];
-    # https://github.com/home-assistant-libs/pytradfri/issues/720
-    broken = versionAtLeast pydantic.version "2";
   };
 }
