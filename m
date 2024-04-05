From: "Kamilla Ova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] algol68g: fix broken links
Date: Fri, 05 Apr 2024 15:51:38 +0000
Message-ID: <301873.patch.086250405a8f@nixpkgs.nixlore.dev>
In-Reply-To: <301873@nixpkgs.nixlore.dev>
References: <301873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301873/commits/086250405a8f1249abb1f22a738340fcbeb81a62
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/algol68g/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/algol68g/package.nix b/pkgs/by-name/al/algol68g/package.nix
index 1622952b3ce5..ec73c60ac588 100644
--- a/pkgs/by-name/al/algol68g/package.nix
+++ b/pkgs/by-name/al/algol68g/package.nix
@@ -17,7 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
   version = "3.4.2";
 
   src = fetchurl {
-    url = "https://jmvdveer.home.xs4all.nl/algol68g-${finalAttrs.version}.tar.gz";
+    # Note: the original source (https://jmvdveer.home.xs4all.nl/algol68g-VERSION.tar.gz)
+    # doesn't keep outdated versions of the source code
+    url = "https://archive.org/download/algol68g-${finalAttrs.version}/algol68g-${finalAttrs.version}.tar.gz";
     hash = "sha256-hKiRMU98sZhGgHhjgtwUNSIv2iPgb4T+dgYw58IGK8Q=";
   };
 
@@ -41,7 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = let
     pdfdoc = fetchurl {
-      url = "https://jmvdveer.home.xs4all.nl/learning-algol-68-genie.pdf";
+      # Note: the original source (https://jmvdveer.home.xs4all.nl/learning-algol-68-genie.pdf)
+      # doesn't have a stable link to documentation
+      url = "https://archive.org/download/algol68g-${finalAttrs.version}/learning-algol-68-genie.pdf";
       hash = "sha256-QCwn1e/lVfTYTeolCFErvfMhvwCgsBnASqq2K+NYmlU=";
     };
   in lib.optionalString withPDFDoc
