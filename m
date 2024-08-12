From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.ipyvuetify: 1.9.4 -> 1.10.0
Date: Mon, 12 Aug 2024 03:43:12 +0000
Message-ID: <334052.patch.f9e28e44d9b6@nixpkgs.nixlore.dev>
In-Reply-To: <334052@nixpkgs.nixlore.dev>
References: <334052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334052/commits/f9e28e44d9b6c38811729d8b0f568be8a5025df4
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipyvuetify/default.nix     | 24 ++++---------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/ipyvuetify/default.nix b/pkgs/development/python-modules/ipyvuetify/default.nix
index 63e3d23c433a..85a1b016ac06 100644
--- a/pkgs/development/python-modules/ipyvuetify/default.nix
+++ b/pkgs/development/python-modules/ipyvuetify/default.nix
@@ -3,45 +3,31 @@
   buildPythonPackage,
   fetchPypi,
   # Python Inputs
-  jupyter-packaging,
-  jupyterlab,
   setuptools,
-  wheel,
   ipyvue,
 }:
 
 buildPythonPackage rec {
   pname = "ipyvuetify";
-  version = "1.9.4";
+  version = "1.10.0";
   pyproject = true;
 
   # GitHub version tries to run npm (Node JS)
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wpwfN68wpj2+lLb4w0erAZYa7OrbVhNfGMv0635oiVs=";
+    hash = "sha256-h97mqq3zFu4n7Ymnmz08P14PLltjjaBoFzYEhTJUWsE=";
   };
 
   # drop pynpm which tries to install node_modules
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "jupyter_packaging~=0.7.9" "jupyter_packaging" \
-      --replace-fail "jupyterlab~=3.0" "jupyterlab" \
+      --replace-fail '"jupyterlab~=4.0",' "" \
       --replace-fail '"pynpm"' ""
-
-    substituteInPlace setup.py \
-      --replace-fail "from pynpm import NPMPackage" "" \
-      --replace-fail "from generate_source import generate_source" "" \
-      --replace-fail 'setup(cmdclass={"egg_info": js_prerelease(egg_info)})' 'setup()'
   '';
 
-  nativeBuildInputs = [
-    jupyter-packaging
-    jupyterlab
-    setuptools
-    wheel
-  ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ ipyvue ];
+  dependencies = [ ipyvue ];
 
   doCheck = false; # no tests on PyPi/GitHub
   pythonImportsCheck = [ "ipyvuetify" ];
