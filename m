From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ghc: autoreconfHook
Date: Thu, 03 Apr 2025 11:05:33 +0000
Message-ID: <395724.patch.5262359b32c9@nixpkgs.nixlore.dev>
In-Reply-To: <395724@nixpkgs.nixlore.dev>
References: <395724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395724/commits/5262359b32c940d754e3c597b4bd75726dec2d61
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to apply patches that modify configure.ac and
friends, but given we're already including most of it as inputs
anyway, we might as well just always do it and get the additional
benefit of knowing that the generated code corresponds to the source.
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index e6d90a785c15..336024fed115 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -22,14 +22,12 @@
 
   # build-tools
   bootPkgs,
-  autoconf,
-  automake,
+  autoreconfHook,
   coreutils,
   fetchurl,
   fetchgit,
   perl,
   python3,
-  m4,
   sphinx,
   xattr,
   autoSignDarwinBinariesHook,
@@ -614,15 +612,12 @@ stdenv.mkDerivation (
 
     nativeBuildInputs =
       [
+        autoreconfHook
         perl
         hadrian
         bootPkgs.alex
         bootPkgs.happy
         bootPkgs.hscolour
-        # autoconf and friends are necessary for hadrian to create the bindist
-        autoconf
-        automake
-        m4
         # Python is used in a few scripts invoked by hadrian to generate e.g. rts headers.
         python3
         # Tool used to update GHC's settings file in postInstall
