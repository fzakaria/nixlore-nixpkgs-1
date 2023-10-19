From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] sbcl: disable traceroot (GC) test on aarch64-linux
Date: Thu, 19 Oct 2023 16:03:50 +0000
Message-ID: <262107.patch.f8719ace2a6f@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107/commits/f8719ace2a6f1e53ab850cd16d107246ab3e6d1d
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn’t about perfect test coverage, but about codifying what works today.
---
 pkgs/development/compilers/sbcl/default.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 50f7900554d0..351f4dd861ac 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -102,16 +102,27 @@ stdenv.mkDerivation (self: rec {
     ./fix-2.4.0-aarch64-darwin.patch
   ];
 
-  postPatch = lib.optionalString (builtins.elem stdenv.hostPlatform.system [
+  # I don’t know why these are failing (on ofBorg), and I’d rather just disable
+  # them and move forward with the succeeding tests than block testing
+  # altogether. One by one hopefully we can fix these (on ofBorg,
+  # upstream--somehow some way) in due time.
+  disabledTestFiles = lib.optionals (builtins.elem stdenv.hostPlatform.system [
     "x86_64-linux"
     "x86_64-darwin"
     "aarch64-linux"
-  ]) ''
-    rm -f tests/foreign-stack-alignment.impure.lisp
+  ]) [
+    "foreign-stack-alignment.impure.lisp"
     # Floating point tests are fragile
     # https://sourceforge.net/p/sbcl/mailman/message/58728554/
-    rm -f tests/compiler.pure.lisp \
-          tests/float.pure.lisp
+    "compiler.pure.lisp"
+    "float.pure.lisp"
+  ] ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-linux") [
+    # This is failing on aarch64-linux on ofBorg. Not on my local machine nor on
+    # a VM on my laptop. Not sure what’s wrong.
+    "traceroot.impure.lisp"
+  ];
+  postPatch = lib.optionalString (self.disabledTestFiles != [ ]) ''
+    (cd tests ; rm -f ${lib.concatStringsSep " " self.disabledTestFiles})
   ''
   + lib.optionalString purgeNixReferences ''
     # This is the default location to look for the core; by default in $out/lib/sbcl
