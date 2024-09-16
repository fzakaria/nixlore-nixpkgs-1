From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ikos: 3.2 -> 3.3
Date: Mon, 16 Sep 2024 23:00:35 +0000
Message-ID: <342417.patch.45bc652ec60f@nixpkgs.nixlore.dev>
In-Reply-To: <342417@nixpkgs.nixlore.dev>
References: <342417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342417/commits/45bc652ec60f294cff0c5446ef12a98e1094c81b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NASA-SW-VnV/ikos/compare/v3.2...v3.3
---
 .../tools/analysis/ikos/default.nix           | 41 +++++--------------
 .../tools/analysis/ikos/formatter-wrap.patch  | 13 ------
 2 files changed, 10 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/development/tools/analysis/ikos/formatter-wrap.patch

diff --git a/pkgs/development/tools/analysis/ikos/default.nix b/pkgs/development/tools/analysis/ikos/default.nix
index 2319472f754c..e135b4f79a26 100644
--- a/pkgs/development/tools/analysis/ikos/default.nix
+++ b/pkgs/development/tools/analysis/ikos/default.nix
@@ -18,48 +18,26 @@
   graphviz,
 }:
 
-let
-  inherit (python3.pkgs)
-    setuptools
-    wheel
-    build
-    installer
-    wrapPython
-    pygments
-    ;
-in
-
 stdenv.mkDerivation rec {
   pname = "ikos";
-  version = "3.2";
+  version = "3.3";
 
   src = fetchFromGitHub {
     owner = "NASA-SW-VnV";
     repo = "ikos";
     rev = "v${version}";
-    hash = "sha256-zWWfmjYgqhAztGivAJwZ4+yRrAHxgU1CF1Y7vVr95UA=";
+    hash = "sha256-4/M0fyqvzdr0aBPCUuLiBgqMOrHEmikkIjQMB9KSrdo=";
   };
 
-  patches = [
-    # Fix build with GCC 13
-    # https://github.com/NASA-SW-VnV/ikos/pull/262
-    (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/NASA-SW-VnV/ikos/commit/73c816641fb9780f0d3b5e448510363a3cf21ce2.patch";
-      hash = "sha256-bkeSAtxrL+z+6QNiGOWSg7kN8XiZqMxlJiu5Dquhca0=";
-    })
-    # Fix an error in ikos-view; Pygments>=2.12 no longer passes outfile to wrap.
-    ./formatter-wrap.patch
-  ];
-
   nativeBuildInputs = [
     cmake
-    setuptools
-    wheel
-    build
-    installer
-    wrapPython
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+    python3.pkgs.build
+    python3.pkgs.installer
+    python3.pkgs.wrapPython
   ];
+
   buildInputs = [
     boost
     tbb
@@ -74,8 +52,9 @@ stdenv.mkDerivation rec {
     doxygen
     graphviz
   ];
+
   propagatedBuildInputs = [
-    pygments
+    python3.pkgs.pygments
   ];
 
   cmakeFlags = [
diff --git a/pkgs/development/tools/analysis/ikos/formatter-wrap.patch b/pkgs/development/tools/analysis/ikos/formatter-wrap.patch
deleted file mode 100644
index ee4edec70eba..000000000000
--- a/pkgs/development/tools/analysis/ikos/formatter-wrap.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/analyzer/python/ikos/view.py b/analyzer/python/ikos/view.py
-index 4e9ed5d..6643db8 100644
---- a/analyzer/python/ikos/view.py
-+++ b/analyzer/python/ikos/view.py
-@@ -422,7 +422,7 @@ class Formatter(HtmlFormatter):
-         self.call_contexts = {}
-         self.checks = {}
- 
--    def wrap(self, source, outfile):
-+    def wrap(self, source):
-         return self._wrap_code(source)
- 
-     def _wrap_code(self, source):
