From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.python-docs-theme: equalize content
Date: Sat, 04 Nov 2023 03:44:02 +0000
Message-ID: <265377.patch.5dfa3bc7003f@nixpkgs.nixlore.dev>
In-Reply-To: <265377@nixpkgs.nixlore.dev>
References: <265377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265377/commits/5dfa3bc7003fbedb6ac2c3a262242d995c0f8296
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-docs-theme/default.nix             | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-docs-theme/default.nix b/pkgs/development/python-modules/python-docs-theme/default.nix
index 8eb32ed32557..86b858ecd30a 100644
--- a/pkgs/development/python-modules/python-docs-theme/default.nix
+++ b/pkgs/development/python-modules/python-docs-theme/default.nix
@@ -1,26 +1,37 @@
-{ lib, buildPythonPackage, fetchFromGitHub, flit-core, sphinx }:
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, flit-core
+, sphinx
+}:
 
 buildPythonPackage rec {
   pname = "python-docs-theme";
   version = "2023.9";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python";
     repo = "python-docs-theme";
     rev = "refs/tags/${version}";
-    sha256 = "sha256-XVwMEfprTNdNnaW38HMCAu4CswdVjBXYtNWBgqXfbno=";
+    hash = "sha256-XVwMEfprTNdNnaW38HMCAu4CswdVjBXYtNWBgqXfbno=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  nativeBuildInputs = [
+    flit-core
+  ];
 
-  propagatedBuildInputs = [ sphinx ];
+  propagatedBuildInputs = [
+   sphinx
+  ];
 
-  pythonImportsCheck = [ "python_docs_theme" ];
+  pythonImportsCheck = [
+    "python_docs_theme"
+  ];
 
   meta = with lib; {
-    homepage = "https://github.com/python/python-docs-theme";
     description = "Sphinx theme for CPython project";
+    homepage = "https://github.com/python/python-docs-theme";
     changelog = "https://github.com/python/python-docs-theme/blob/${version}/CHANGELOG.rst";
     license = licenses.psfl;
     maintainers = with maintainers; [ kaction ];
