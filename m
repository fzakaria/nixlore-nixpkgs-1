From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pygame-ce: 2.5.2 -> 2.5.3
Date: Sun, 09 Feb 2025 13:42:27 +0000
Message-ID: <380633.patch.2ae7bba20eec@nixpkgs.nixlore.dev>
In-Reply-To: <380633@nixpkgs.nixlore.dev>
References: <380633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380633/commits/2ae7bba20eecaf7d14a49a8d5c172ec02e24cc20
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pygame-community/pygame-ce/releases/tag/2.5.3
---
 .../python-modules/pygame-ce/default.nix        | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
index 470ece383353..aee76f73983c 100644
--- a/pkgs/development/python-modules/pygame-ce/default.nix
+++ b/pkgs/development/python-modules/pygame-ce/default.nix
@@ -30,7 +30,7 @@
 
 buildPythonPackage rec {
   pname = "pygame-ce";
-  version = "2.5.2";
+  version = "2.5.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -39,8 +39,8 @@ buildPythonPackage rec {
     owner = "pygame-community";
     repo = "pygame-ce";
     tag = version;
-    hash = "sha256-9e02ZfBfk18jsVDKKhMwEJiTGMG7VdBEgVh4unMJguY=";
-    # Unicode file cause different checksums on HFS+ vs. other filesystems
+    hash = "sha256-Vl9UwCknbMHdsB1wwo/JqybWz3UbAMegIcO0GpiCxig=";
+    # Unicode files cause different checksums on HFS+ vs. other filesystems
     postFetch = "rm -rf $out/docs/reST";
   };
 
@@ -69,11 +69,12 @@ buildPythonPackage rec {
     ''
       # cython was pinned to fix windows build hangs (pygame-community/pygame-ce/pull/3015)
       substituteInPlace pyproject.toml \
-        --replace-fail '"meson<=1.5.1",' '"meson",' \
-        --replace-fail '"meson-python<=0.16.0",' '"meson-python",' \
-        --replace-fail '"ninja<=1.11.1.1",' "" \
+        --replace-fail '"meson<=1.7.0",' '"meson",' \
+        --replace-fail '"meson-python<=0.17.1",' '"meson-python",' \
+        --replace-fail '"ninja<=1.12.1",' "" \
         --replace-fail '"cython<=3.0.11",' '"cython",' \
-        --replace-fail '"sphinx<=7.2.6",' ""
+        --replace-fail '"sphinx<=8.1.3",' "" \
+        --replace-fail '"sphinx-autoapi<=3.3.2",' ""
       substituteInPlace buildconfig/config_{unix,darwin}.py \
         --replace-fail 'from distutils' 'from setuptools._distutils'
       substituteInPlace src_py/sysfont.py \
@@ -160,7 +161,7 @@ buildPythonPackage rec {
   meta = {
     description = "Pygame Community Edition (CE) - library for multimedia application built on SDL";
     homepage = "https://pyga.me/";
-    changelog = "https://github.com/pygame-community/pygame-ce/releases/tag/${version}";
+    changelog = "https://github.com/pygame-community/pygame-ce/releases/tag/${src.tag}";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ lib.maintainers.pbsds ];
     platforms = lib.platforms.unix;
