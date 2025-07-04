From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.python-snap7: fix broken --replace logic
Date: Fri, 04 Jul 2025 14:14:39 +0000
Message-ID: <422428.patch.541930a8b5f5@nixpkgs.nixlore.dev>
In-Reply-To: <422428@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428/commits/541930a8b5f5e7beda255f41c713824c1e610d69
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-snap7/default.nix   | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/python-snap7/default.nix b/pkgs/development/python-modules/python-snap7/default.nix
index d509215d255d..cbfaa8f750b8 100644
--- a/pkgs/development/python-modules/python-snap7/default.nix
+++ b/pkgs/development/python-modules/python-snap7/default.nix
@@ -1,10 +1,14 @@
 {
   lib,
   buildPythonPackage,
-  snap7,
   fetchFromGitHub,
-  setuptools,
+  python,
   pythonOlder,
+
+  setuptools,
+
+  click,
+  snap7,
 }:
 
 buildPythonPackage rec {
@@ -21,13 +25,14 @@ buildPythonPackage rec {
     hash = "sha256-mcdzgR0z2P5inK9Q+ZQhP5H8vZSaPbRCSEnt+wzG+ro=";
   };
 
-  prePatch = ''
-    substituteInPlace snap7/common.py \
-      --replace "lib_location = None" "lib_location = '${snap7}/lib/libsnap7.so'"
-  '';
-
   build-system = [ setuptools ];
 
+  dependencies = [ click ];
+
+  postInstall = ''
+    ln -s ${snap7}/lib $out/${python.sitePackages}/snap7/lib
+  '';
+
   # Tests require root privileges to open privileged ports
   doCheck = false;
 
