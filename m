From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wolfram: revert to use a single definition for name
Date: Thu, 10 Oct 2024 04:10:00 +0000
Message-ID: <347648.patch.8c7a7a80e282@nixpkgs.nixlore.dev>
In-Reply-To: <347648@nixpkgs.nixlore.dev>
References: <347648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347648/commits/8c7a7a80e282649d2f652a33a4fbe1a97a1033fa
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/wolfram/default.nix            | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/science/math/wolfram/default.nix b/pkgs/applications/science/math/wolfram/default.nix
index 7812e7d11697..60fab9c2bb0f 100644
--- a/pkgs/applications/science/math/wolfram/default.nix
+++ b/pkgs/applications/science/math/wolfram/default.nix
@@ -58,7 +58,7 @@ let versions = callPackage ./versions.nix { };
 
 in
 
-callPackage ./generic.nix rec {
+callPackage ./generic.nix {
 
   inherit cudaSupport cudaPackages;
 
@@ -66,14 +66,13 @@ callPackage ./generic.nix rec {
 
   src = if source == null then found-version.src else source;
 
-  basename = if lib.versionAtLeast found-version.version "14.1.0"
-             then "wolfram"
-             else "mathematica";
-
-  name = (basename
-          + lib.optionalString cudaSupport "-cuda"
-          + "-${found-version.version}"
-          + lib.optionalString (lang != "en") "-${lang}");
+  name =
+    (if lib.versionAtLeast found-version.version "14.1.0"
+     then "wolfram"
+     else "mathematica")
+    + lib.optionalString cudaSupport "-cuda"
+    + "-${found-version.version}"
+    + lib.optionalString (lang != "en") "-${lang}";
 
   meta = with lib; {
     description = "Wolfram Mathematica computational software system";
