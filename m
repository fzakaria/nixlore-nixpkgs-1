From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python311Packages.dm-haiku: 0.10.0 -> 0.11.0
Date: Tue, 09 Jan 2024 20:56:03 +0000
Message-ID: <279901.patch.0e1746ad5783@nixpkgs.nixlore.dev>
In-Reply-To: <279901@nixpkgs.nixlore.dev>
References: <279901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279901/commits/0e1746ad578321d7a977dce44072341dd9bf04fd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/google-deepmind/dm-haiku/releases/tag/v0.0.11
---
 .../python-modules/dm-haiku/default.nix        | 18 +++++++++---------
 .../python-modules/dm-haiku/tests.nix          |  1 +
 2 files changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/dm-haiku/default.nix b/pkgs/development/python-modules/dm-haiku/default.nix
index 08c1716867a7..6ff6ff412b7e 100644
--- a/pkgs/development/python-modules/dm-haiku/default.nix
+++ b/pkgs/development/python-modules/dm-haiku/default.nix
@@ -1,6 +1,9 @@
 { buildPythonPackage
 , fetchFromGitHub
 , fetchpatch
+, absl-py
+, flax
+, numpy
 , callPackage
 , lib
 , jmp
@@ -10,23 +13,17 @@
 
 buildPythonPackage rec {
   pname = "dm-haiku";
-  version = "0.0.10";
+  version = "0.0.11";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "deepmind";
-    repo = pname;
+    repo = "dm-haiku";
     rev = "refs/tags/v${version}";
-    hash = "sha256-EZx3o6PgTeFjTwI9Ko9H39EqPSE0yLWWpsdqX6ALlo4=";
+    hash = "sha256-xve1vNsVOC6/HVtzmzswM/Sk3uUNaTtqNAKheFb/tmI=";
   };
 
   patches = [
-    # https://github.com/deepmind/dm-haiku/issues/717
-    (fetchpatch {
-      name = "remove-typing-extensions.patch";
-      url = "https://github.com/deepmind/dm-haiku/commit/c22867db1a3314a382bd2ce36511e2b756dc32a8.patch";
-      hash = "sha256-SxJc8FrImwMqTJ5OuJ1f4T+HfHgW/sGqXeIqlxEatlE=";
-    })
     # https://github.com/deepmind/dm-haiku/pull/672
     (fetchpatch {
       name = "fix-find-namespace-packages.patch";
@@ -41,8 +38,11 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    absl-py
+    flax
     jaxlib
     jmp
+    numpy
     tabulate
   ];
 
diff --git a/pkgs/development/python-modules/dm-haiku/tests.nix b/pkgs/development/python-modules/dm-haiku/tests.nix
index dec909729dcf..3a99bd3ac85a 100644
--- a/pkgs/development/python-modules/dm-haiku/tests.nix
+++ b/pkgs/development/python-modules/dm-haiku/tests.nix
@@ -20,6 +20,7 @@
 
 buildPythonPackage {
   pname = "dm-haiku-tests";
+  format = "other";
   inherit (dm-haiku) version;
 
   src = dm-haiku.testsout;
