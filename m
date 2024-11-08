From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python313Packages.jedi: 0.19.1 -> 0.19.1-unstable-2024-10-17
Date: Fri, 08 Nov 2024 22:48:17 +0000
Message-ID: <354627.patch.bf586e1e6318@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/bf586e1e6318c18d414b10740ee18c464f238c84
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast-forward to git master, which is supposed to get released as 0.19.2 soon.
---
 .../python-modules/jedi/default.nix           | 23 ++++---------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index b88dc9311e91..b5202d560a3d 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
-  fetchpatch2,
 
   # build-system
   setuptools,
@@ -19,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "jedi";
-  version = "0.19.1";
+  version = "0.19.1-unstable-2024-10-17";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -27,22 +26,14 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "davidhalter";
     repo = "jedi";
-    rev = "v${version}";
-    hash = "sha256-MD7lIKwAwULZp7yLE6jiao2PU6h6RIl0SQ/6b4Lq+9I=";
+    rev = "30adf43a8929ade8a9e0abee6921a5043c962215";
+    hash = "sha256-ytpNKpbaisdd+BXsZBpJV09JRCrX1JcKAelDpIW0bR8=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    (fetchpatch2 {
-      # pytest8 compat
-      url = "https://github.com/davidhalter/jedi/commit/39c8317922f8f0312c12127cad10aea38d0ed7b5.patch";
-      hash = "sha256-wXHWcfoRJUl+ADrNMML0+DYTcRTyLs55Qrs7sDqT8BA=";
-    })
-  ];
-
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ parso ];
+  dependencies = [ parso ];
 
   nativeCheckInputs = [
     attrs
@@ -58,10 +49,6 @@ buildPythonPackage rec {
       # sensitive to platform, causes false negatives on darwin
       "test_import"
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isAarch64 && pythonOlder "3.9") [
-      # AssertionError: assert 'foo' in ['setup']
-      "test_init_extension_module"
-    ]
     ++ lib.optionals (stdenv.targetPlatform.useLLVM or false) [
       # InvalidPythonEnvironment: The python binary is potentially unsafe.
       "test_create_environment_executable"
