From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libraptor2: unstable-2022-06-06 -> 2.0.16
Date: Sat, 13 Jan 2024 22:28:12 +0000
Message-ID: <280822.patch.3dd10b8f4468@nixpkgs.nixlore.dev>
In-Reply-To: <280822@nixpkgs.nixlore.dev>
References: <280822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280822/commits/3dd10b8f44687b2f2e1d43be01447107be979171
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librdf/raptor2.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/librdf/raptor2.nix b/pkgs/development/libraries/librdf/raptor2.nix
index 4503a0cc43ed..89090c0148f7 100644
--- a/pkgs/development/libraries/librdf/raptor2.nix
+++ b/pkgs/development/libraries/librdf/raptor2.nix
@@ -14,13 +14,14 @@
 
 stdenv.mkDerivation rec {
   pname = "raptor2";
-  version = "unstable-2022-06-06";
+  version = "2.0.16";
+  underscoredVersion = lib.strings.replaceStrings ["."] ["_"] version;
 
   src = fetchFromGitHub {
     owner = "dajobe";
     repo = "raptor";
-    rev = "3cca62a33da68143b687c9e486eefc7c7cbb4586";
-    sha256 = "sha256-h03IyFH1GHPqajfHBBTb19lCEu+VXzQLGC1wiEGVvgY=";
+    rev = "${pname}_${underscoredVersion}";
+    sha256 = "sha256-Eic63pV2p154YkSmkqWr86fGTr+XmVGy5l5/6q14LQM=";
   };
 
   cmakeFlags = [
@@ -29,13 +30,7 @@ stdenv.mkDerivation rec {
   ];
 
   patches = [
-    # https://github.com/dajobe/raptor/pull/52
-    (fetchpatch {
-      name = "fix-cmake-generated-pc-file";
-      url = "https://github.com/dajobe/raptor/commit/fa1ef9a27d8762f5588ac2e92554a188e73dee9f.diff";
-      sha256 = "sha256-zXIbrYGgC9oTpiD0WUikT4vRdc9b6bsyfnDkwUSlqao=";
-    })
-    # pull upstream fix for libxml2-2.11 API compatibility:
+    # pull upstream fix for libxml2-2.11 API compatibility, part of unreleased 2.0.17
     #   https://github.com/dajobe/raptor/pull/58
     (fetchpatch {
       name = "libxml2-2.11.patch";
