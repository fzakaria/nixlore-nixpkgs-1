From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] botan: split into a separate bin, doc, man output
Date: Wed, 04 Sep 2024 14:49:12 +0000
Message-ID: <339560.patch.c8a92b6001c9@nixpkgs.nixlore.dev>
In-Reply-To: <339560@nixpkgs.nixlore.dev>
References: <339560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339560/commits/c8a92b6001c98fd71e0e5da348e5f302e62068b3
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/botan/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
index 8be711df6a27..81c38c2d982b 100644
--- a/pkgs/development/libraries/botan/default.nix
+++ b/pkgs/development/libraries/botan/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   python3,
+  docutils,
   bzip2,
   zlib,
   darwin,
@@ -25,8 +26,11 @@ let
       strictDeps = true;
 
       outputs = [
+        "bin"
         "out"
         "dev"
+        "doc"
+        "man"
       ];
 
       src = fetchurl {
@@ -36,7 +40,11 @@ let
 
       inherit patches;
 
-      nativeBuildInputs = [ python3 ];
+      nativeBuildInputs = [
+        python3
+        docutils
+      ];
+
       buildInputs =
         [
           bzip2
@@ -59,10 +67,14 @@ let
       botanConfigureFlags =
         [
           "--prefix=${placeholder "out"}"
+          "--bindir=${placeholder "bin"}/bin"
+          "--docdir=${placeholder "doc"}/share/doc"
+          "--mandir=${placeholder "man"}/share/man"
           "--no-install-python-module"
           "--build-targets=${lib.concatStringsSep "," finalAttrs.buildTargets}"
           "--with-bzip2"
           "--with-zlib"
+          "--with-rst2man"
         ]
         ++ lib.optionals stdenv.cc.isClang [
           "--cc=clang"
