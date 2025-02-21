From: =?utf-8?q?Luka_Bla=C5=A1kovi=C4=87?= <lblasc@tvbeat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyopenssl: 24.3.0 -> 25.0.0
Date: Fri, 21 Feb 2025 08:59:29 +0000
Message-ID: <383868.patch.986e8a7c6f9d@nixpkgs.nixlore.dev>
In-Reply-To: <383868@nixpkgs.nixlore.dev>
References: <383868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383868/commits/986e8a7c6f9d95def757bbaee352d92a3c964112
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopenssl/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
index 44a525bcb695..27bc056da2c6 100644
--- a/pkgs/development/python-modules/pyopenssl/default.nix
+++ b/pkgs/development/python-modules/pyopenssl/default.nix
@@ -11,18 +11,20 @@
   sphinxHook,
   sphinx-rtd-theme,
   pytest-rerunfailures,
+  typing-extensions,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "pyopenssl";
-  version = "24.3.0";
+  version = "25.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyca";
     repo = "pyopenssl";
     tag = version;
-    hash = "sha256-otK7Y7Kb/l3QOErhAcuDHB/CKG9l1vH2BTnOieAWNc0=";
+    hash = "sha256-CQHLEtNb2jX7WNAYlmv5EIgepetMl81Xl3AJuRqOHow=";
   };
 
   outputs = [
@@ -41,7 +43,9 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "cryptography" ];
 
-  dependencies = [ cryptography ];
+  dependencies = [
+    cryptography
+  ] ++ lib.optionals (pythonOlder "3.13") [ typing-extensions ];
 
   nativeCheckInputs = [
     pretend
