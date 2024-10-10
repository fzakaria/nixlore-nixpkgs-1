From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wolfram: add rec to allow reference to basename
Date: Thu, 10 Oct 2024 04:09:59 +0000
Message-ID: <347648.patch.245d9e5da4c5@nixpkgs.nixlore.dev>
In-Reply-To: <347648@nixpkgs.nixlore.dev>
References: <347648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347648/commits/245d9e5da4c577775bd5ce54ab58217091c8db9f
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/wolfram/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/wolfram/default.nix b/pkgs/applications/science/math/wolfram/default.nix
index 7e5dad631b04..7812e7d11697 100644
--- a/pkgs/applications/science/math/wolfram/default.nix
+++ b/pkgs/applications/science/math/wolfram/default.nix
@@ -58,20 +58,23 @@ let versions = callPackage ./versions.nix { };
 
 in
 
-callPackage ./generic.nix {
+callPackage ./generic.nix rec {
 
   inherit cudaSupport cudaPackages;
 
   inherit (found-version) version lang;
 
   src = if source == null then found-version.src else source;
+
   basename = if lib.versionAtLeast found-version.version "14.1.0"
-               then "wolfram"
-               else "mathematica";
+             then "wolfram"
+             else "mathematica";
+
   name = (basename
           + lib.optionalString cudaSupport "-cuda"
           + "-${found-version.version}"
           + lib.optionalString (lang != "en") "-${lang}");
+
   meta = with lib; {
     description = "Wolfram Mathematica computational software system";
     homepage = "http://www.wolfram.com/mathematica/";
