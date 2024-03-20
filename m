From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.aiorpcx: refactor
Date: Wed, 20 Mar 2024 17:04:41 +0000
Message-ID: <297491.patch.a7af28f20573@nixpkgs.nixlore.dev>
In-Reply-To: <297491@nixpkgs.nixlore.dev>
References: <297491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297491/commits/a7af28f20573d023a1bcd71411a20a97b9602d7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiorpcx/default.nix        | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiorpcx/default.nix b/pkgs/development/python-modules/aiorpcx/default.nix
index 5686a7dafd12..cd7c14148f88 100644
--- a/pkgs/development/python-modules/aiorpcx/default.nix
+++ b/pkgs/development/python-modules/aiorpcx/default.nix
@@ -3,31 +3,41 @@
 , buildPythonPackage
 , pythonOlder
 , attrs
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "aiorpcx";
   version = "0.23.1";
-  format = "setuptools";
+  pypoject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit version;
     pname = "aiorpcX";
-    sha256 = "sha256-WyMALxpNXTCF4xVVoHUZxe+NTEAHHrSZVW/9qBFIYKI=";
+    hash = "sha256-WyMALxpNXTCF4xVVoHUZxe+NTEAHHrSZVW/9qBFIYKI=";
   };
 
-  propagatedBuildInputs = [ attrs ];
+  nativeBuildInputs = [
+    setuptools
+  ];
 
-  disabled = pythonOlder "3.6";
+  propagatedBuildInputs = [
+    attrs
+  ];
 
   # Checks needs internet access
   doCheck = false;
 
-  pythonImportsCheck = [ "aiorpcx" ];
+  pythonImportsCheck = [
+    "aiorpcx"
+  ];
 
   meta = with lib; {
     description = "Transport, protocol and framing-independent async RPC client and server implementation";
     homepage = "https://github.com/kyuupichan/aiorpcX";
+    changelog = "https://github.com/kyuupichan/aiorpcX/blob/${version}/docs/changelog.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ prusnak ];
   };
