From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.pygame-ce: 2.5.1 -> 2.5.2
Date: Tue, 29 Oct 2024 17:45:23 +0000
Message-ID: <352150.patch.a944e83f1d64@nixpkgs.nixlore.dev>
In-Reply-To: <352150@nixpkgs.nixlore.dev>
References: <352150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352150/commits/a944e83f1d64e6c212623ee016e823a101905529
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pygame-community/pygame-ce/releases/tag/2.5.2
---
 .../python-modules/pygame-ce/default.nix      | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pygame-ce/default.nix b/pkgs/development/python-modules/pygame-ce/default.nix
index 5c9e2432c822..660452bde665 100644
--- a/pkgs/development/python-modules/pygame-ce/default.nix
+++ b/pkgs/development/python-modules/pygame-ce/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "pygame-ce";
-  version = "2.5.1";
+  version = "2.5.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     owner = "pygame-community";
     repo = "pygame-ce";
     rev = "refs/tags/${version}";
-    hash = "sha256-bt/6ukXZU79CWFqov9JON9ktQ/c4NKLxhX4Jif3Enxs=";
+    hash = "sha256-9e02ZfBfk18jsVDKKhMwEJiTGMG7VdBEgVh4unMJguY=";
     # Unicode file cause different checksums on HFS+ vs. other filesystems
     postFetch = "rm -rf $out/docs/reST";
   };
@@ -67,10 +67,10 @@ buildPythonPackage rec {
     ''
       # cython was pinned to fix windows build hangs (pygame-community/pygame-ce/pull/3015)
       substituteInPlace pyproject.toml \
-        --replace-fail '"cython<=3.0.10",' '"cython",' \
-        --replace-fail '"meson<=1.5.0",' '"meson",' \
-        --replace-fail '"sphinx<=7.2.6",' "" \
-        --replace-fail '"ninja<=1.11.1.1",' ""
+        --replace-fail '"meson<=1.5.1",' '"meson",' \
+        --replace-fail '"ninja<=1.11.1.1",' "" \
+        --replace-fail '"cython<=3.0.11",' '"cython",' \
+        --replace-fail '"sphinx<=7.2.6",' ""
       substituteInPlace buildconfig/config_{unix,darwin}.py \
         --replace-fail 'from distutils' 'from setuptools._distutils'
       substituteInPlace src_py/sysfont.py \
@@ -151,12 +151,12 @@ buildPythonPackage rec {
     "pygame.version"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Pygame Community Edition (CE) - library for multimedia application built on SDL";
     homepage = "https://pyga.me/";
     changelog = "https://github.com/pygame-community/pygame-ce/releases/tag/${version}";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ pbsds ];
-    platforms = platforms.unix;
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ lib.maintainers.pbsds ];
+    platforms = lib.platforms.unix;
   };
 }
