From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonnet: Fix build failures on Darwin
Date: Mon, 05 Feb 2024 21:52:00 +0000
Message-ID: <286572.patch.d201a2c752ab@nixpkgs.nixlore.dev>
In-Reply-To: <286572@nixpkgs.nixlore.dev>
References: <286572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286572/commits/d201a2c752ab3b815533f9dd7070bd2f9e76c246
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jekyll fails to build on Darwin due to downstream failures in nokogiri;
we can just skip building docs on Darwin for now.  I bet nobody actually
uses the docs output from this package.
---
 pkgs/development/compilers/jsonnet/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/jsonnet/default.nix b/pkgs/development/compilers/jsonnet/default.nix
index 8e723cdb8211..4b546e438c48 100644
--- a/pkgs/development/compilers/jsonnet/default.nix
+++ b/pkgs/development/compilers/jsonnet/default.nix
@@ -1,9 +1,12 @@
-{ stdenv, lib, jekyll, cmake, fetchFromGitHub, gtest }:
+{ stdenv, lib, jekyll, cmake, fetchFromGitHub, gtest
+  # jekyll build fails on Darwin as of 2024-02-05
+, withDocumentation ? (!stdenv.isDarwin)
+}:
 
 stdenv.mkDerivation rec {
   pname = "jsonnet";
   version = "0.20.0";
-  outputs = [ "out" "doc" ];
+  outputs = [ "out" ] ++ lib.optional withDocumentation "doc";
 
   src = fetchFromGitHub {
     rev = "v${version}";
@@ -12,7 +15,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-FtVJE9alEl56Uik+nCpJMV5DMVVmRCnE1xMAiWdK39Y=";
   };
 
-  nativeBuildInputs = [ jekyll cmake ];
+  nativeBuildInputs = [ cmake ] ++ lib.optional withDocumentation jekyll;
   buildInputs = [ gtest ];
 
   cmakeFlags = [
@@ -31,11 +34,11 @@ stdenv.mkDerivation rec {
 
   # Upstream writes documentation in html, not in markdown/rst, so no
   # other output formats, sorry.
-  postBuild = ''
+  postBuild = lib.optionalString withDocumentation ''
     jekyll build --source ../doc --destination ./html
   '';
 
-  postInstall = ''
+  postInstall = lib.optionalString withDocumentation ''
     mkdir -p $out/share/doc/jsonnet
     cp -r ./html $out/share/doc/jsonnet
   '';
