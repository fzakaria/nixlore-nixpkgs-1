From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sudo: fix cross-compilation linking error
Date: Fri, 08 Nov 2024 19:57:12 +0000
Message-ID: <354576.patch.3e1a9ffb61ae@nixpkgs.nixlore.dev>
In-Reply-To: <354576@nixpkgs.nixlore.dev>
References: <354576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354576/commits/3e1a9ffb61ae001dcacdf7ba0e71b70bf06e7016
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sudo/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/security/sudo/default.nix b/pkgs/tools/security/sudo/default.nix
index d238ef3166c6..1fecbceb98cb 100644
--- a/pkgs/tools/security/sudo/default.nix
+++ b/pkgs/tools/security/sudo/default.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, fetchpatch
 , fetchurl
 , buildPackages
 , coreutils
@@ -30,6 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/Makefile.in --replace 04755 0755
   '';
 
+  patches = [
+    # Fix for https://github.com/NixOS/nixpkgs/issues/354544
+    (fetchpatch {
+      url = "https://www.sudo.ws/repos/sudo/raw-rev/71e3f5a288e1ac21151b1b9577f0fe3745671cf7";
+      hash = "sha256-L4AF1ee+qW9QKLrUzL5+hC5EznNC9k7sNeVGNBAJ6S4=";
+    })
+  ];
+
   configureFlags = [
     "--with-env-editor"
     "--with-editor=/run/current-system/sw/bin/nano"
