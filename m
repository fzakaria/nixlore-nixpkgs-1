From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.anybadge: fixup build and deps
Date: Sun, 09 Feb 2025 22:45:18 +0000
Message-ID: <380747.patch.2c16cfa02fa8@nixpkgs.nixlore.dev>
In-Reply-To: <380747@nixpkgs.nixlore.dev>
References: <380747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380747/commits/2c16cfa02fa8cc92b710a11010d0c53602a9fbfe
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anybadge/default.nix            | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/anybadge/default.nix b/pkgs/development/python-modules/anybadge/default.nix
index dc7fffcf2582..37c6bac63dee 100644
--- a/pkgs/development/python-modules/anybadge/default.nix
+++ b/pkgs/development/python-modules/anybadge/default.nix
@@ -6,6 +6,7 @@
   pytestCheckHook,
   pythonOlder,
   requests,
+  sh,
 }:
 
 buildPythonPackage rec {
@@ -22,14 +23,21 @@ buildPythonPackage rec {
     hash = "sha256-9qGmiIGzVdWHMyurMqTqEz+NKYlc/5zt6HPsssCH4Pk=";
   };
 
-  # setup.py reads its version from the TRAVIS_TAG environment variable
-  TRAVIS_TAG = "v${version}";
+  # replace version info, also remove the need for git to check the tag for build
+  postPatch = ''
+    substituteInPlace ./setup.py \
+      --replace 'version=get_version()' 'version="${version}"'
 
-  propagatedBuildInputs = [ packaging ];
+    substituteInPlace ./anybadge/__init__.py \
+      --replace '"0.0.0"' '"${version}"'
+  '';
+
+  dependencies = [ packaging ];
 
   nativeCheckInputs = [
     pytestCheckHook
     requests
+    sh
   ];
 
   disabledTests = [
