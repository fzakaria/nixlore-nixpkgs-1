From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.python-ipware: 0.9.0 -> 2.0.0
Date: Wed, 29 Nov 2023 20:33:17 +0000
Message-ID: <271025.patch.0835f4bc1f70@nixpkgs.nixlore.dev>
In-Reply-To: <271025@nixpkgs.nixlore.dev>
References: <271025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271025/commits/0835f4bc1f709e20c8890114483165e590f85906
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-ipware/default.nix       | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-ipware/default.nix b/pkgs/development/python-modules/python-ipware/default.nix
index fb652df4a9e0..5564eabdb4f6 100644
--- a/pkgs/development/python-modules/python-ipware/default.nix
+++ b/pkgs/development/python-modules/python-ipware/default.nix
@@ -3,11 +3,12 @@
 , fetchFromGitHub
 , pythonOlder
 , unittestCheckHook
+, setuptools
 }:
 buildPythonPackage rec {
   pname = "python-ipware";
-  version = "0.9.0";
-  format = "setuptools";
+  version = "2.0.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -15,12 +16,17 @@ buildPythonPackage rec {
     owner = "un33k";
     repo = "python-ipware";
     rev = "v${version}";
-    hash = "sha256-RK624ktIzoLBD/2mB65zcYZ+o8axDE16bJpB6TwG4h4=";
+    hash = "sha256-j43uAcb1dyKe/SHQLLR+QJS6hKGB5qxjb9NiJaUPj8Y=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   pythonImportsCheck = [
-    "ipware"
+    "python_ipware"
   ];
+
   nativeCheckInputs = [
     unittestCheckHook
   ];
