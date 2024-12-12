From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] montserrat: 7.222 -> 9.000
Date: Thu, 12 Dec 2024 13:58:07 +0000
Message-ID: <364603.patch.70287f2041c4@nixpkgs.nixlore.dev>
In-Reply-To: <364603@nixpkgs.nixlore.dev>
References: <364603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364603/commits/70287f2041c403312276b8978385f86873fb7fb4
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JulietaUla/montserrat/compare/v7.222...v9.000
---
 pkgs/by-name/mo/montserrat/package.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mo/montserrat/package.nix b/pkgs/by-name/mo/montserrat/package.nix
index 5251367f5193..cdd11322f13e 100644
--- a/pkgs/by-name/mo/montserrat/package.nix
+++ b/pkgs/by-name/mo/montserrat/package.nix
@@ -4,26 +4,27 @@
   fetchFromGitHub,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "montserrat";
-  version = "7.222";
+  version = "9.000";
 
   src = fetchFromGitHub {
     owner = "JulietaUla";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-eVCRn2OtNI5NuYZBQy06HKnMMXhPPnFxI8m8kguZjg0=";
+    repo = "montserrat";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-fKgq3eUxrYBZtJuw2gs0K0wpW4BNqX5cDErF3IQ2ft4=";
   };
 
+  dontBuild = true;
+
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/fonts/{otf,ttf,woff,woff2}
+    mkdir -p $out/share/fonts/
 
-    mv fonts/otf/*.otf $out/share/fonts/otf
-    mv fonts/ttf/*.ttf $out/share/fonts/ttf
-    mv fonts/webfonts/*.woff $out/share/fonts/woff
-    mv fonts/webfonts/*.woff2 $out/share/fonts/woff2
+    mv fonts/otf $out/share/fonts/otf
+    mv fonts/ttf $out/share/fonts/ttf
+    mv fonts/webfonts $out/share/fonts/woff2
 
     runHook postInstall
   '';
@@ -38,4 +39,4 @@ stdenvNoCC.mkDerivation rec {
       jk
     ];
   };
-}
+})
