From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.marisa-trie: unvendor marisa
Date: Tue, 27 May 2025 03:09:01 +0000
Message-ID: <411283.patch.31b5e6052913@nixpkgs.nixlore.dev>
In-Reply-To: <411283@nixpkgs.nixlore.dev>
References: <411283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411283/commits/31b5e605291373dfd5491b98ef9a305f07116766
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/marisa-trie/default.nix    | 17 +++++++----
 .../marisa-trie/unvendor-marisa.patch         | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++-
 3 files changed, 45 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/marisa-trie/unvendor-marisa.patch

diff --git a/pkgs/development/python-modules/marisa-trie/default.nix b/pkgs/development/python-modules/marisa-trie/default.nix
index 43fdeb62c572..df7746784847 100644
--- a/pkgs/development/python-modules/marisa-trie/default.nix
+++ b/pkgs/development/python-modules/marisa-trie/default.nix
@@ -2,6 +2,8 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  replaceVars,
+  marisa-cpp,
   cython,
   setuptools,
   pytestCheckHook,
@@ -23,22 +25,27 @@ buildPythonPackage rec {
     hash = "sha256-OifECOKu/APg8dJbL/KvuFqsNWj2+iripTtXouh84p0=";
   };
 
+  patches = [
+    (replaceVars ./unvendor-marisa.patch {
+      marisa = lib.getDev marisa-cpp;
+    })
+  ];
+
   build-system = [
     cython
     setuptools
   ];
 
+  buildInputs = [
+    marisa-cpp
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
     readme-renderer
     hypothesis
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "hypothesis==" "hypothesis>="
-  '';
-
   preBuild = ''
     ./update_cpp.sh
   '';
diff --git a/pkgs/development/python-modules/marisa-trie/unvendor-marisa.patch b/pkgs/development/python-modules/marisa-trie/unvendor-marisa.patch
new file mode 100644
index 000000000000..26ac8156a06b
--- /dev/null
+++ b/pkgs/development/python-modules/marisa-trie/unvendor-marisa.patch
@@ -0,0 +1,30 @@
+diff --git a/setup.py b/setup.py
+index c0c5c03..6373a2a 100755
+--- a/setup.py
++++ b/setup.py
+@@ -71,15 +71,6 @@ setup(
+     license=LICENSE,
+     url="https://github.com/pytries/marisa-trie",
+     classifiers=CLASSIFIERS,
+-    libraries=[
+-        (
+-            "libmarisa-trie",
+-            {
+-                "sources": MARISA_FILES,
+-                "include_dirs": [MARISA_SOURCE_DIR, MARISA_INCLUDE_DIR],
+-            },
+-        )
+-    ],
+     ext_modules=[
+         Extension(
+             "marisa_trie",
+@@ -94,7 +85,8 @@ setup(
+                 "src/std_iostream.cpp",
+                 "src/trie.cpp",
+             ],
+-            include_dirs=[MARISA_INCLUDE_DIR],
++            include_dirs=["@marisa@/include"],
++            libraries=["marisa"],
+         )
+     ],
+     python_requires=">=3.8",
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db00c2c12939..d4d60bb0f41f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8539,7 +8539,9 @@ self: super: with self; {
 
   marisa = callPackage ../development/python-modules/marisa { inherit (pkgs) marisa; };
 
-  marisa-trie = callPackage ../development/python-modules/marisa-trie { };
+  marisa-trie = callPackage ../development/python-modules/marisa-trie {
+    marisa-cpp = pkgs.marisa;
+  };
 
   markdown = callPackage ../development/python-modules/markdown { };
 
