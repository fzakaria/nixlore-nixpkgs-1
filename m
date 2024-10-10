From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/applications/science/math/wolfram/default.nix
Date: Thu, 10 Oct 2024 04:09:58 +0000
Message-ID: <347648.patch.ac01b161ef7a@nixpkgs.nixlore.dev>
In-Reply-To: <347648@nixpkgs.nixlore.dev>
References: <347648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347648/commits/ac01b161ef7a8f6dcd5013cec0c9824fc2fe4036
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Doron Behar <doron.behar@gmail.com>
---
 pkgs/applications/science/math/wolfram/default.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/science/math/wolfram/default.nix b/pkgs/applications/science/math/wolfram/default.nix
index 34a4cf404baa..7e5dad631b04 100644
--- a/pkgs/applications/science/math/wolfram/default.nix
+++ b/pkgs/applications/science/math/wolfram/default.nix
@@ -65,16 +65,13 @@ callPackage ./generic.nix {
   inherit (found-version) version lang;
 
   src = if source == null then found-version.src else source;
-
-  name = let
-    basename = if lib.versionAtLeast found-version.version "14.1.0"
+  basename = if lib.versionAtLeast found-version.version "14.1.0"
                then "wolfram"
                else "mathematica";
-  in (basename
-      + lib.optionalString cudaSupport "-cuda"
-      + "-${found-version.version}"
-      + lib.optionalString (lang != "en") "-${lang}");
-
+  name = (basename
+          + lib.optionalString cudaSupport "-cuda"
+          + "-${found-version.version}"
+          + lib.optionalString (lang != "en") "-${lang}");
   meta = with lib; {
     description = "Wolfram Mathematica computational software system";
     homepage = "http://www.wolfram.com/mathematica/";
