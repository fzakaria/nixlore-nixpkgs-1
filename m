From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.zlib-ng: 0.5.0 -> 0.5.0
Date: Fri, 09 Aug 2024 15:47:05 +0000
Message-ID: <333483.patch.73af18ee3dfe@nixpkgs.nixlore.dev>
In-Reply-To: <333483@nixpkgs.nixlore.dev>
References: <333483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333483/commits/73af18ee3dfec4f4927dc8f8c33199c73b21a8b7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pycompression/python-zlib-ng/blob/v0.5.0/CHANGELOG.rst
---
 .../python-modules/zlib-ng/default.nix           | 16 +++++++++++++---
 .../python-modules/zlib-ng/version.patch         | 16 ++++++++++++++++
 2 files changed, 29 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/zlib-ng/version.patch

diff --git a/pkgs/development/python-modules/zlib-ng/default.nix b/pkgs/development/python-modules/zlib-ng/default.nix
index d8c926c4729b..697a8405ecbd 100644
--- a/pkgs/development/python-modules/zlib-ng/default.nix
+++ b/pkgs/development/python-modules/zlib-ng/default.nix
@@ -2,10 +2,12 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  substituteAll,
 
   # build-system
   cmake,
   setuptools,
+  versioningit,
 
   # native dependencies
   zlib-ng,
@@ -16,19 +18,27 @@
 
 buildPythonPackage rec {
   pname = "zlib-ng";
-  version = "0.4.3";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pycompression";
     repo = "python-zlib-ng";
     rev = "v${version}";
-    hash = "sha256-M0R39vUX3JMDEDJfsRzg1ipxbWJ/kl0FzW6ZUMXvGDs=";
+    hash = "sha256-H8Niz6BbmNCccNKHBfRma4SUt0RY846fCiHidEvcd5E=";
   };
 
-  nativeBuildInputs = [
+  patches = [
+    (substituteAll {
+      src = ./version.patch;
+      inherit version;
+    })
+  ];
+
+  build-system = [
     cmake
     setuptools
+    versioningit
   ];
 
   dontUseCmakeConfigure = true;
diff --git a/pkgs/development/python-modules/zlib-ng/version.patch b/pkgs/development/python-modules/zlib-ng/version.patch
new file mode 100644
index 000000000000..e1f335525646
--- /dev/null
+++ b/pkgs/development/python-modules/zlib-ng/version.patch
@@ -0,0 +1,16 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 28ae41d..05ad409 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -2,9 +2,8 @@
+ requires = ["setuptools>=64", "versioningit>=1.1.0"]
+ build-backend = "setuptools.build_meta"
+ 
+-[tool.versioningit.vcs]
+-method="git"
+-default-tag = "v0.0.0"
++[tool.versioningit]
++default-version = "@version@"
+ 
+ [tool.versioningit.write]
+ file = "src/zlib_ng/_version.py"
