From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nyxt: 3.11.8 -> 3.12.0
Date: Thu, 24 Oct 2024 06:47:20 +0000
Message-ID: <350881.patch.157258e46565@nixpkgs.nixlore.dev>
In-Reply-To: <350881@nixpkgs.nixlore.dev>
References: <350881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350881/commits/157258e465650ab2636352353d5f248d00dd6e7d
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add update script as well.
---
 pkgs/applications/networking/browsers/nyxt/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
index b8d17500db27..0fb67d46bc09 100644
--- a/pkgs/applications/networking/browsers/nyxt/default.nix
+++ b/pkgs/applications/networking/browsers/nyxt/default.nix
@@ -26,15 +26,16 @@
 , xdg-utils
 , xclip
 , wl-clipboard
+, nix-update-script
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nyxt";
-  version = "3.11.8";
+  version = "3.12.0";
 
   src = fetchzip {
     url = "https://github.com/atlas-engineer/nyxt/releases/download/${finalAttrs.version}/nyxt-${finalAttrs.version}-source-with-submodules.tar.xz";
-    hash = "sha256-mLf2dvnXYUwPEB3QkoB/O3m/e96t6ISUZNfh+y1ArX4=";
+    hash = "sha256-T5p3OaWp28rny81ggdE9iXffmuh6wt6XSuteTOT8FLI=";
     stripRoot = false;
   };
 
@@ -97,7 +98,10 @@ stdenv.mkDerivation (finalAttrs: {
   # prevent corrupting core in exe
   dontStrip = true;
 
-  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  passthru = {
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { };
+  };
 
   meta = with lib; {
     description = "Infinitely extensible web-browser (with Lisp development files using WebKitGTK platform port)";
