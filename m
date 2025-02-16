From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.explorerscript: 0.2.1.post2 -> 0.2.3
Date: Sun, 16 Feb 2025 23:53:06 +0000
Message-ID: <382696.patch.1a379815bb9a@nixpkgs.nixlore.dev>
In-Reply-To: <382696@nixpkgs.nixlore.dev>
References: <382696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382696/commits/1a379815bb9a330585abba05df47468527c1bb4f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SkyTemple/explorerscript/compare/refs/tags/0.2.1.post2...0.2.3
---
 .../python-modules/explorerscript/default.nix    | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/explorerscript/default.nix b/pkgs/development/python-modules/explorerscript/default.nix
index 76d92bb173c2..329e6baf2149 100644
--- a/pkgs/development/python-modules/explorerscript/default.nix
+++ b/pkgs/development/python-modules/explorerscript/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "explorerscript";
-  version = "0.2.1.post2";
+  version = "0.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SkyTemple";
     repo = "explorerscript";
     tag = version;
-    hash = "sha256-cKEceWr7XmZbuomPOmjQ32ptAjz3LZDQBWAgZEFadDY=";
+    hash = "sha256-fh40HCU12AVA3cZ5xvRott+93qo8VzHFsbPzTkoV3x4=";
     # Include a pinned antlr4 fork used as a C++ library
     fetchSubmodules = true;
   };
@@ -29,19 +29,17 @@ buildPythonPackage rec {
   build-system = [
     setuptools
     scikit-build-core
-    ninja
-    cmake
     pybind11
   ];
 
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
   # The source include some auto-generated ANTLR code that could be recompiled, but trying that resulted in a crash while decompiling unionall.ssb.
   # We thus do not rebuild them.
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "scikit-build-core<=0.9.8" scikit-build-core
-  '';
-
   dontUseCmakeConfigure = true;
 
   pythonRelaxDeps = [
