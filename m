From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] opentracing-cpp: migrate to by-name
Date: Sun, 18 Aug 2024 03:13:53 +0000
Message-ID: <335500.patch.76038bfa6f7d@nixpkgs.nixlore.dev>
In-Reply-To: <335500@nixpkgs.nixlore.dev>
References: <335500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335500/commits/76038bfa6f7d6c628817629fae06f43245488c6f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentracing-cpp/package.nix   | 26 +++++++++++++++++++
 .../libraries/opentracing-cpp/default.nix     | 26 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 26 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/op/opentracing-cpp/package.nix
 delete mode 100644 pkgs/development/libraries/opentracing-cpp/default.nix

diff --git a/pkgs/by-name/op/opentracing-cpp/package.nix b/pkgs/by-name/op/opentracing-cpp/package.nix
new file mode 100644
index 000000000000..801021b8377e
--- /dev/null
+++ b/pkgs/by-name/op/opentracing-cpp/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "opentracing-cpp";
+  version = "1.6.0";
+  src = fetchFromGitHub {
+    owner = "opentracing";
+    repo = "opentracing-cpp";
+    rev = "v${version}";
+    sha256 = "09wdwbz8gbjgyqi764cyb6aw72wng6hwk44xpl432gl7whrrysvi";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "C++ implementation of the OpenTracing API";
+    homepage = "https://opentracing.io";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/libraries/opentracing-cpp/default.nix b/pkgs/development/libraries/opentracing-cpp/default.nix
deleted file mode 100644
index 801021b8377e..000000000000
--- a/pkgs/development/libraries/opentracing-cpp/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "opentracing-cpp";
-  version = "1.6.0";
-  src = fetchFromGitHub {
-    owner = "opentracing";
-    repo = "opentracing-cpp";
-    rev = "v${version}";
-    sha256 = "09wdwbz8gbjgyqi764cyb6aw72wng6hwk44xpl432gl7whrrysvi";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  meta = {
-    description = "C++ implementation of the OpenTracing API";
-    homepage = "https://opentracing.io";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6d1116db509..c30e71f6f5d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22531,8 +22531,6 @@ with pkgs;
 
   lightspark = callPackage ../misc/lightspark { };
 
-  opentracing-cpp = callPackage ../development/libraries/opentracing-cpp { };
-
   ligolo-ng = callPackage ../tools/networking/ligolo-ng { };
 
   linenoise = callPackage ../development/libraries/linenoise { };
