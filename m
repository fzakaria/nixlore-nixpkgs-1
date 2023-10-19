From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] sbcl: disable all checks on x86_64-darwin
Date: Thu, 19 Oct 2023 16:03:51 +0000
Message-ID: <262107.patch.3029b8dc4dcd@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107/commits/3029b8dc4dcd5cc0bcc8855c242795ab29f8d1cb
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 351f4dd861ac..fbd0970848d1 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -108,7 +108,6 @@ stdenv.mkDerivation (self: rec {
   # upstream--somehow some way) in due time.
   disabledTestFiles = lib.optionals (builtins.elem stdenv.hostPlatform.system [
     "x86_64-linux"
-    "x86_64-darwin"
     "aarch64-linux"
   ]) [
     "foreign-stack-alignment.impure.lisp"
@@ -188,7 +187,11 @@ stdenv.mkDerivation (self: rec {
     runHook postBuild
   '';
 
-  doCheck = true;
+  # Tests on ofBorg’s x86_64-darwin platforms are so unstable that a random one
+  # will fail every other run. There’s a deeper problem here; we might as well
+  # disable them entirely so at least the other platforms get to benefit from
+  # testing.
+  doCheck = stdenv.hostPlatform.system != "x86_64-darwin";
 
   # From the INSTALL docs
   checkPhase = ''
