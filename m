From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.msgspec: 0.18.6 -> 0.19.0
Date: Sat, 11 Jan 2025 08:55:53 +0000
Message-ID: <372868.patch.a8d446e8fe95@nixpkgs.nixlore.dev>
In-Reply-To: <372868@nixpkgs.nixlore.dev>
References: <372868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372868/commits/a8d446e8fe95fee7ba9c6245f5af7b63983ce34f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jcrist/msgspec/compare/refs/tags/0.18.6...0.19.0

Changelog: https://github.com/jcrist/msgspec/releases/tag/0.19.0
---
 .../python-modules/msgspec/default.nix          | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/msgspec/default.nix b/pkgs/development/python-modules/msgspec/default.nix
index 5ddf2c46a659..61503c3a51d6 100644
--- a/pkgs/development/python-modules/msgspec/default.nix
+++ b/pkgs/development/python-modules/msgspec/default.nix
@@ -2,14 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "msgspec";
-  version = "0.18.6";
+  version = "0.19.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -18,21 +17,9 @@ buildPythonPackage rec {
     owner = "jcrist";
     repo = "msgspec";
     tag = version;
-    hash = "sha256-xqtV60saQNINPMpOnZRSDnicedPSPBUQwPSE5zJGrTo=";
+    hash = "sha256-g2yhw9fMucBHlGx9kAMQL87znXlQT9KbxQ/QcmUetqI=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "python-3.13-compat.patch";
-      url = "https://github.com/jcrist/msgspec/commit/7ade46952adea22f3b2bb9c2b8b3139e4f2831b7.patch";
-      includes = [
-        "msgspec/_core.c"
-        "msgspec/_utils.py"
-      ];
-      hash = "sha256-yYotfJXUOaFiqvy0u+LqAx2YYnibNDXA24cE1ibPSOc=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   # Requires libasan to be accessible
