From: "Samuel Hierholzer (Adfinis AG)" <samuel.hierholzer@adfinis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lbdbq: 0.48.1 -> 0.56
Date: Thu, 06 Feb 2025 08:45:42 +0000
Message-ID: <379789.patch.87c3183a76c6@nixpkgs.nixlore.dev>
In-Reply-To: <379789@nixpkgs.nixlore.dev>
References: <379789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379789/commits/87c3183a76c69091be8d119c14f521dc6b252ef9
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lb/lbdb/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/lb/lbdb/package.nix b/pkgs/by-name/lb/lbdb/package.nix
index c0cdd532a25f..2fafe782da50 100644
--- a/pkgs/by-name/lb/lbdb/package.nix
+++ b/pkgs/by-name/lb/lbdb/package.nix
@@ -29,11 +29,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "lbdb";
-  version = "0.48.1";
+  version = "0.56";
 
   src = fetchurl {
-    url = "https://www.spinnaker.de/lbdb/download/lbdb_${version}.tar.gz";
-    sha256 = "1gr5l2fr9qbdccga8bhsrpvz6jxigvfkdxrln9wyf2xpps5cdjxh";
+    url = "https://www.spinnaker.de/lbdb/download/lbdb-${version}.tar.gz";
+    sha256 = "sha256-uqaiO2E5TXkreyIeGWHZulcQYUyTJOj1mzXBJsK0504=";
   };
 
   buildInputs =
@@ -55,12 +55,6 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./add-methods-to-rc.patch
-    # fix undefined exec_prefix. Remove with the next release
-    (fetchpatch {
-      url = "https://github.com/RolandRosenfeld/lbdb/commit/60b7bae255011f59212d96adfbded459d6a27129.patch";
-      sha256 = "129zg086glmlalrg395jq8ljcp787dl3rxjf9v7apsd8mqfdkl2v";
-      excludes = [ "debian/changelog" ];
-    })
   ];
 
   meta = with lib; {
