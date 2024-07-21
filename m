From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.cx-freeze: fix build
Date: Sun, 21 Jul 2024 20:16:59 +0000
Message-ID: <328982.patch.df6f9dda8bfb@nixpkgs.nixlore.dev>
In-Reply-To: <328982@nixpkgs.nixlore.dev>
References: <328982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328982/commits/df6f9dda8bfbf6f9c84b2320cb10e7017a312c89
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes
https://hydra.nixos.org/build/266518067
https://hydra.nixos.org/build/265126944

I did not manage to locate where distutils is used, leaving py312 broken
---
 .../python-modules/cx-freeze/default.nix      | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cx-freeze/default.nix b/pkgs/development/python-modules/cx-freeze/default.nix
index bc6ebb6820c8..854e75f08b56 100644
--- a/pkgs/development/python-modules/cx-freeze/default.nix
+++ b/pkgs/development/python-modules/cx-freeze/default.nix
@@ -4,8 +4,9 @@
   fetchPypi,
   pythonOlder,
   ncurses,
-  importlib-metadata,
   setuptools,
+  filelock,
+  typing-extensions,
   wheel,
   patchelf,
 }:
@@ -23,22 +24,28 @@ buildPythonPackage rec {
     hash = "sha256-M1wwutDj5lNlXyMJkzCEWL7cmXuvW3qZXoZB3rousoc=";
   };
 
-  nativeBuildInputs = [
+  pythonRelaxDeps = [
+    "setuptools"
+    "wheel"
+  ];
+
+  build-system = [
     setuptools
     wheel
   ];
 
-  propagatedBuildInputs = [
-    importlib-metadata # upstream has this for 3.8 as well
+  buildInputs = [
     ncurses
+  ];
+
+  dependencies = [
+    filelock
     setuptools
+  ] ++ lib.optionals (pythonOlder "3.10") [
+    typing-extensions
   ];
 
   postPatch = ''
-    # timestamp need to come after 1980 for zipfiles and nix store is set to epoch
-    substituteInPlace cx_Freeze/freezer.py \
-      --replace "st.st_mtime" "time.time()"
-
     sed -i /patchelf/d pyproject.toml
   '';
 
