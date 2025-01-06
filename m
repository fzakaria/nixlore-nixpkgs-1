From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subversion: remove obsolete Darwin cruft
Date: Mon, 06 Jan 2025 01:28:12 +0000
Message-ID: <371316.patch.dbd31d478b76@nixpkgs.nixlore.dev>
In-Reply-To: <371316@nixpkgs.nixlore.dev>
References: <371316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371316/commits/dbd31d478b76ca5bc27b0db76a2f602a55e7e334
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds fine without any of this.
---
 .../version-management/subversion/default.nix | 22 +++----------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
index d981757990bf..353f567172b4 100644
--- a/pkgs/applications/version-management/subversion/default.nix
+++ b/pkgs/applications/version-management/subversion/default.nix
@@ -37,10 +37,6 @@ assert pythonBindings -> swig != null && python3 != null && py3c != null;
 assert javahlBindings -> jdk != null && perl != null;
 
 let
-  # Update libtool for macOS 11 support
-  needsAutogen =
-    stdenv.hostPlatform.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11";
-
   common =
     {
       version,
@@ -64,7 +60,7 @@ let
           "man"
         ];
 
-        nativeBuildInputs = lib.optionals needsAutogen [
+        nativeBuildInputs = [
           autoconf
           libtool
           python3
@@ -86,11 +82,7 @@ let
             py3c
           ]
           ++ lib.optional perlBindings perl
-          ++ lib.optional saslSupport sasl
-          ++ lib.optionals stdenv.hostPlatform.isDarwin [
-            CoreServices
-            Security
-          ];
+          ++ lib.optional saslSupport sasl;
 
         patches = [ ./apr-1.patch ] ++ extraPatches;
 
@@ -105,15 +97,7 @@ let
         # "-P" CPPFLAG is needed to build Python bindings and subversionClient
         CPPFLAGS = [ "-P" ];
 
-        env = lib.optionalAttrs stdenv.cc.isClang {
-          NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
-            "-Wno-error=implicit-function-declaration"
-            "-Wno-error=implicit-int"
-            "-Wno-int-conversion"
-          ];
-        };
-
-        preConfigure = lib.optionalString needsAutogen ''
+        preConfigure = ''
           ./autogen.sh
         '';
 
