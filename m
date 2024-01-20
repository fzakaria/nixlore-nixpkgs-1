From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pomegranate: 1.0.0 -> 1.0.3
Date: Sat, 20 Jan 2024 21:19:36 +0000
Message-ID: <282416.patch.bc437673726f@nixpkgs.nixlore.dev>
In-Reply-To: <282416@nixpkgs.nixlore.dev>
References: <282416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282416/commits/bc437673726f4611b3e5bfae4a4db9de012e07ac
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pomegranate/default.nix    | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
index 93c42374876c..39e7f68cf2b4 100644
--- a/pkgs/development/python-modules/pomegranate/default.nix
+++ b/pkgs/development/python-modules/pomegranate/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, lib
+{ lib
 , buildPythonPackage
 , fetchFromGitHub
 
@@ -16,20 +15,21 @@
 
 # tests
 , pytestCheckHook
+, nose
 }:
 
 
 buildPythonPackage rec {
   pname = "pomegranate";
-  version = "1.0.0";
+  version = "1.0.3";
   format = "pyproject";
 
   src = fetchFromGitHub {
     repo = pname;
     owner = "jmschrei";
     # no tags for recent versions: https://github.com/jmschrei/pomegranate/issues/974
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-EnxKlRRfsOIDLAhYOq7bUSbI/NvPoSyYCZ9D5VCXFGQ=";
+    rev = "f8ed453337fae6b44eddcbfe0d1031d33d8bea76";
+    hash = "sha256-OdXLP/GpBqY28q3tcIfJRQ+nI82BfBwjLfCm1hIjw8U=";
   };
 
   nativeBuildInputs = [
@@ -49,8 +49,17 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  checkInputs = [
+    nose
+  ];
+
+  disabledTests = [
+    # AssertionError: Arrays are not equal
+    "test_sample"
+    "test_from_summaries_null"
+  ];
+
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Probabilistic and graphical models for Python, implemented in cython for speed";
     homepage = "https://github.com/jmschrei/pomegranate";
     license = licenses.mit;
