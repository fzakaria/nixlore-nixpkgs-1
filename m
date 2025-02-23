From: "Dennis" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pettingzoo: fix dependencies
Date: Sun, 23 Feb 2025 14:44:07 +0000
Message-ID: <384526.patch.869ad3ecc1ae@nixpkgs.nixlore.dev>
In-Reply-To: <384526@nixpkgs.nixlore.dev>
References: <384526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384526/commits/869ad3ecc1aec5c0f7369b2290907f428aaab84a
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pettingzoo/default.nix     | 29 +++++++------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/pettingzoo/default.nix b/pkgs/development/python-modules/pettingzoo/default.nix
index c302e34a9306..347ec5eddf4e 100644
--- a/pkgs/development/python-modules/pettingzoo/default.nix
+++ b/pkgs/development/python-modules/pettingzoo/default.nix
@@ -1,27 +1,28 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
+  chess,
   fetchFromGitHub,
-  setuptools,
-  wheel,
   gymnasium,
   numpy,
-  chess,
   pillow,
+  pre-commit,
   pybox2d,
   pygame,
   pymunk,
-  rlcard,
-  scipy,
-  pre-commit,
   pynput,
   pytest,
   pytest-cov-stub,
   pytest-markdown-docs,
   pytest-xdist,
   pytestCheckHook,
+  pythonOlder,
+  rlcard,
+  scipy,
+  setuptools,
+  shimmy,
   stdenv,
+  wheel,
 }:
 
 buildPythonPackage rec {
@@ -49,17 +50,7 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    all = [
-      chess
-      # multi-agent-ale-py
-      pillow
-      pybox2d
-      pygame
-      pymunk
-      rlcard
-      scipy
-      # shimmy
-    ];
+    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") optional-dependencies));
     atari = [
       # multi-agent-ale-py
       pygame
@@ -72,7 +63,7 @@ buildPythonPackage rec {
       chess
       pygame
       rlcard
-      # shimmy
+      shimmy
     ];
     mpe = [ pygame ];
     other = [ pillow ];
