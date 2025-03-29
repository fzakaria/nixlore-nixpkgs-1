From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mpv: 1.0.6 -> 1.0.7
Date: Sat, 29 Mar 2025 12:05:30 +0000
Message-ID: <394298.patch.8d2bb2ab1a07@nixpkgs.nixlore.dev>
In-Reply-To: <394298@nixpkgs.nixlore.dev>
References: <394298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394298/commits/8d2bb2ab1a07be795ae9fd5a501780181f98b25c
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpv/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
index 9f92995dd8bb..e6460bec7a88 100644
--- a/pkgs/development/python-modules/mpv/default.nix
+++ b/pkgs/development/python-modules/mpv/default.nix
@@ -3,34 +3,35 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
   mpv,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "mpv";
-  version = "1.0.6";
+  version = "1.0.7";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "jaseg";
     repo = "python-mpv";
     rev = "v${version}";
-    hash = "sha256-1axVJ8XXs0ZPgsVux3+6YUm1KttLceZyyHOuUEHIFl4=";
+    hash = "sha256-2sYWTzj7+ozezNX0uFdJW+A0K6bwAmiVvqo/lr9UToA=";
   };
 
+  disabled = pythonOlder "3.9";
+
   nativeBuildInputs = [ setuptools ];
 
   buildInputs = [ mpv ];
 
   postPatch = ''
     substituteInPlace mpv.py \
-      --replace "sofile = ctypes.util.find_library('mpv')" \
-                'sofile = "${mpv}/lib/libmpv${stdenv.hostPlatform.extensions.sharedLibrary}"'
+      --replace-fail "sofile = ctypes.util.find_library('mpv')" \
+                     'sofile = "${mpv}/lib/libmpv${stdenv.hostPlatform.extensions.sharedLibrary}"'
   '';
 
-  # tests impure, will error if it can't load libmpv.so
-  doCheck = false;
   pythonImportsCheck = [ "mpv" ];
 
   meta = with lib; {
