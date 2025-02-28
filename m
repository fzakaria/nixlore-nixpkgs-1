From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scons: 4.7.0 -> 4.9.1
Date: Fri, 28 Feb 2025 01:44:48 +0000
Message-ID: <385693.patch.98e3e8fcdc40@nixpkgs.nixlore.dev>
In-Reply-To: <385693@nixpkgs.nixlore.dev>
References: <385693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385693/commits/98e3e8fcdc400e87385a9e9db485736623ba23ca
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scons/no-man-pages.patch | 14 ------------
 pkgs/by-name/sc/scons/package.nix        | 29 +++++++-----------------
 2 files changed, 8 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/sc/scons/no-man-pages.patch

diff --git a/pkgs/by-name/sc/scons/no-man-pages.patch b/pkgs/by-name/sc/scons/no-man-pages.patch
deleted file mode 100644
index 4dd459b8261e..000000000000
--- a/pkgs/by-name/sc/scons/no-man-pages.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/setup.cfg
-+++ b/setup.cfg
-@@ -67,11 +67,6 @@ console_scripts =
- SCons.Tool.docbook = *.*
- 
- 
--[options.data_files]
--. = scons.1
--    scons-time.1
--    sconsign.1
--
- [sdist]
-     dist_dir=build/dist
- 
diff --git a/pkgs/by-name/sc/scons/package.nix b/pkgs/by-name/sc/scons/package.nix
index 3f5c39877a11..cd4728817314 100644
--- a/pkgs/by-name/sc/scons/package.nix
+++ b/pkgs/by-name/sc/scons/package.nix
@@ -1,39 +1,26 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   python3Packages,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "scons";
-  version = "4.7.0";
+  version = "4.9.1";
 
   src = fetchFromGitHub {
     owner = "Scons";
     repo = "scons";
-    rev = version;
-    hash = "sha256-7VzGuz9CAUF6MRCEpj5z1FkZD19/Ic+YBukYQocvkr0=";
+    tag = version;
+    hash = "sha256-G0ckAsDBnDQTP9/9K/k47xDDK5naufPOJpJAf532+kM=";
   };
 
   pyproject = true;
 
-  patches = [
-    ./env.patch
-    ./no-man-pages.patch
-    # Fix builds on sandboxed Darwin: https://github.com/SCons/scons/pull/4603
-    (fetchpatch {
-      url = "https://github.com/SCons/scons/commit/2d5e3a40a613225b329776ab9dbd9abcd2d24222.patch";
-      hash = "sha256-N1xQOvsPTi7a2maEZJQVu6vJ9AoWMqDOsScXHp9KuXI=";
-    })
-  ];
-
-  build-system = [
-    python3Packages.setuptools
-  ];
-
-  dependencies = [
-    python3Packages.distutils
-  ];
+  patches = [ ./env.patch ];
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [ python3Packages.distutils ];
 
   setupHook = ./setup-hook.sh;
 
