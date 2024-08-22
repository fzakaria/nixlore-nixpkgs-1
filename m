From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] astyle: support building as a library
Date: Thu, 22 Aug 2024 14:15:31 +0000
Message-ID: <336548.patch.8242d3154615@nixpkgs.nixlore.dev>
In-Reply-To: <336548@nixpkgs.nixlore.dev>
References: <336548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336548/commits/8242d3154615766ad6890abc3d35ca0c6770fdb1
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has to be a separate package, because it can't do both.
---
 pkgs/development/tools/misc/astyle/default.nix | 13 ++++++++++++-
 pkgs/top-level/all-packages.nix                |  1 +
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/astyle/default.nix b/pkgs/development/tools/misc/astyle/default.nix
index 606518ebf143..613209b3a988 100644
--- a/pkgs/development/tools/misc/astyle/default.nix
+++ b/pkgs/development/tools/misc/astyle/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, cmake }:
+{ stdenv, lib, fetchurl, cmake, asLibrary ? false }:
 
 stdenv.mkDerivation rec {
   pname = "astyle";
@@ -11,6 +11,17 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  # upstream repo includes a build/ directory
+  cmakeBuildDir = "_build";
+
+  cmakeFlags = lib.optional asLibrary [
+    "-DBUILD_SHARED_LIBS=ON"
+  ];
+
+  postInstall = lib.optionalString asLibrary ''
+    install -Dm444 ../src/astyle.h $out/include/astyle.h
+  '';
+
   meta = with lib; {
     description = "Source code indenter, formatter, and beautifier for C, C++, C# and Java";
     mainProgram = "astyle";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3450ec74ab5..a2093d841765 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17416,6 +17416,7 @@ with pkgs;
   asn2quickder = python3Packages.callPackage ../development/tools/asn2quickder { };
 
   astyle = callPackage ../development/tools/misc/astyle { };
+  libastyle = astyle.override { asLibrary = true; };
 
   automaticcomponenttoolkit = callPackage ../development/tools/misc/automaticcomponenttoolkit { };
 
