From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.mpv: get rid of rec
Date: Sat, 08 Jun 2024 16:59:09 +0000
Message-ID: <318319.patch.c839d808573b@nixpkgs.nixlore.dev>
In-Reply-To: <318319@nixpkgs.nixlore.dev>
References: <318319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318319/commits/c839d808573bc5cf007c03a9e437ff90233bd1e8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mpv/default.nix            | 61 ++++++++++---------
 1 file changed, 32 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
index 9f06f39ac4d4..6e136216a85d 100644
--- a/pkgs/development/python-modules/mpv/default.nix
+++ b/pkgs/development/python-modules/mpv/default.nix
@@ -7,39 +7,42 @@
   stdenv,
 }:
 
-buildPythonPackage rec {
-  pname = "mpv";
-  version = "1.0.6";
-  format = "pyproject";
+let
+  argset = {
+    pname = "mpv";
+    version = "1.0.6";
+    format = "pyproject";
 
-  src = fetchFromGitHub {
-    owner = "jaseg";
-    repo = "python-mpv";
-    rev = "v${version}";
-    hash = "sha256-1axVJ8XXs0ZPgsVux3+6YUm1KttLceZyyHOuUEHIFl4=";
-  };
+    src = fetchFromGitHub {
+      owner = "jaseg";
+      repo = "python-mpv";
+      rev = "v${argset.version}";
+      hash = "sha256-1axVJ8XXs0ZPgsVux3+6YUm1KttLceZyyHOuUEHIFl4=";
+    };
 
-  nativeBuildInputs = [ setuptools ];
+    nativeBuildInputs = [ setuptools ];
 
-  buildInputs = [ mpv ];
+    buildInputs = [ mpv ];
 
-  postPatch = ''
-    substituteInPlace mpv.py \
-      --replace "sofile = ctypes.util.find_library('mpv')" \
-                'sofile = "${mpv}/lib/libmpv${stdenv.hostPlatform.extensions.sharedLibrary}"'
-  '';
+    postPatch = ''
+      substituteInPlace mpv.py \
+        --replace "sofile = ctypes.util.find_library('mpv')" \
+                  'sofile = "${mpv}/lib/libmpv${stdenv.hostPlatform.extensions.sharedLibrary}"'
+    '';
 
-  # tests impure, will error if it can't load libmpv.so
-  doCheck = false;
-  pythonImportsCheck = [ "mpv" ];
+    # tests impure, will error if it can't load libmpv.so
+    doCheck = false;
+    pythonImportsCheck = [ "mpv" ];
 
-  meta = {
-    homepage = "https://github.com/jaseg/python-mpv";
-    description = "A python interface to the mpv media player";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [
-      onny
-      AndersonTorres
-    ];
+    meta = {
+      homepage = "https://github.com/jaseg/python-mpv";
+      description = "A python interface to the mpv media player";
+      license = lib.licenses.agpl3Plus;
+      maintainers = with lib.maintainers; [
+        onny
+        AndersonTorres
+      ];
+    };
   };
-}
+in
+buildPythonPackage argset
