From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.easy-thumbnails: patch Python 3.13 compatibility
Date: Sun, 11 May 2025 21:49:30 +0000
Message-ID: <406274.patch.7dabf49b10c8@nixpkgs.nixlore.dev>
In-Reply-To: <406274@nixpkgs.nixlore.dev>
References: <406274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406274/commits/7dabf49b10c868108ba552119cb6c74878663a32
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/easy-thumbnails/default.nix           | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/easy-thumbnails/default.nix b/pkgs/development/python-modules/easy-thumbnails/default.nix
index b5c960c6cdb6..fdf598660a65 100644
--- a/pkgs/development/python-modules/easy-thumbnails/default.nix
+++ b/pkgs/development/python-modules/easy-thumbnails/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   django,
   fetchFromGitHub,
+  fetchpatch,
   pillow,
   pythonOlder,
   reportlab,
@@ -27,6 +28,14 @@ buildPythonPackage rec {
     hash = "sha256-8JTHYQIBbu/4fknK2ZEQeDSgaxKGDfflxumcFMpaGQk=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "python313-compat.patch";
+      url = "https://github.com/SmileyChris/easy-thumbnails/pull/650.patch";
+      hash = "sha256-qD/YnDlDZ7DghLv/mxjQ2o6pSl3fGR+Ipx5NX2BV6zc=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
