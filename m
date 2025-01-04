From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sage.lib: ignore narrowing error on clang-19
Date: Sat, 04 Jan 2025 11:06:31 +0000
Message-ID: <370822.patch.9e6475352d53@nixpkgs.nixlore.dev>
In-Reply-To: <370822@nixpkgs.nixlore.dev>
References: <370822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370822/commits/9e6475352d53475fbe344e869c36ee59f43108c1
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`https://github.com/sagemath/sage/pull/39249`

The v_index type is an integer and in the code there are lots of places where
the significant bytes of an 8 byte type are lost in assignment. However, this
is the only one which causes an error. A workaround is to ignore the error or
to preform the assignment outside of the initializer list.
---
 pkgs/by-name/sa/sage/sagelib.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sa/sage/sagelib.nix b/pkgs/by-name/sa/sage/sagelib.nix
index 98096eadb669..408a015a2a9a 100644
--- a/pkgs/by-name/sa/sage/sagelib.nix
+++ b/pkgs/by-name/sa/sage/sagelib.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   sage-src,
   env-locations,
   python,
@@ -118,6 +120,13 @@ buildPythonPackage rec {
     readline
   ];
 
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    # code tries to assign a unsigned long to an int in an initialized list
+    # leading to this error.
+    # https://github.com/sagemath/sage/pull/39249
+    NIX_CFLAGS_COMPILE = "-Wno-error=c++11-narrowing-const-reference";
+  };
+
   propagatedBuildInputs = [
     # native dependencies (TODO: determine which ones need to be propagated)
     blas
