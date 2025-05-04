From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-issues: Fix RiscV cross-compile
Date: Sun, 04 May 2025 15:16:20 +0000
Message-ID: <404137.patch.0b6a333e0505@nixpkgs.nixlore.dev>
In-Reply-To: <404137@nixpkgs.nixlore.dev>
References: <404137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404137/commits/0b6a333e0505c9d6612830d6cbc3b442538eaa18
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-issues/default.nix  | 34 +++++++++++--------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-issues/default.nix b/pkgs/development/python-modules/sphinx-issues/default.nix
index ea8f4268fb97..56ce164e897f 100644
--- a/pkgs/development/python-modules/sphinx-issues/default.nix
+++ b/pkgs/development/python-modules/sphinx-issues/default.nix
@@ -1,46 +1,52 @@
 {
+  stdenv,
   lib,
   buildPythonPackage,
   sphinx,
   fetchFromGitHub,
   pandoc,
+  enableManpages ? !stdenv.buildPlatform.isRiscV64,
 }:
 
 buildPythonPackage rec {
   pname = "sphinx-issues";
   version = "3.0.1";
   format = "setuptools";
-  outputs = [
-    "out"
-    "doc"
-  ];
 
   src = fetchFromGitHub {
     owner = "sloria";
     repo = "sphinx-issues";
-    rev = version;
-    sha256 = "1lns6isq9kwcw8z4jwgy927f7idx9srvri5adaa5zmypw5x47hha";
+    tag = version;
+    hash = "sha256-CsJDeuHX11+UaqrEvLNOvcXjjkj+cUk+4ozPhHU02tI=";
   };
 
-  pythonImportsCheck = [ "sphinx_issues" ];
+  outputs =
+    [
+      "out"
+    ]
+    ++ lib.optionals enableManpages [
+      "doc"
+    ];
 
-  propagatedBuildInputs = [ sphinx ];
+  dependencies = [ sphinx ];
 
-  nativeBuildInputs = [ pandoc ];
+  nativeBuildInputs = lib.optionals enableManpages [ pandoc ];
 
-  postBuild = ''
+  postBuild = lib.optionalString enableManpages ''
     pandoc -f rst -t html --standalone < README.rst > README.html
   '';
 
-  postInstall = ''
+  postInstall = lib.optionalString enableManpages ''
     mkdir -p $doc/share/doc/$name/html
     cp README.html $doc/share/doc/$name/html
   '';
 
-  meta = with lib; {
+  pythonImportsCheck = [ "sphinx_issues" ];
+
+  meta = {
     homepage = "https://github.com/sloria/sphinx-issues";
     description = "Sphinx extension for linking to your project's issue tracker";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kaction ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaction ];
   };
 }
