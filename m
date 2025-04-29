From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hebcal: 4.24 -> 5.9.0
Date: Tue, 29 Apr 2025 21:59:00 +0000
Message-ID: <402921.patch.361fc34bf104@nixpkgs.nixlore.dev>
In-Reply-To: <402921@nixpkgs.nixlore.dev>
References: <402921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402921/commits/361fc34bf1047f5f9dfc2d75446c91c2d46119a2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hebcal/hebcal/compare/v4.24...v5.9.0
---
 pkgs/by-name/he/hebcal/package.nix | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/he/hebcal/package.nix b/pkgs/by-name/he/hebcal/package.nix
index c21900545a89..e7177f8da736 100644
--- a/pkgs/by-name/he/hebcal/package.nix
+++ b/pkgs/by-name/he/hebcal/package.nix
@@ -1,32 +1,35 @@
 {
   lib,
-  stdenv,
+  buildGoModule,
   fetchFromGitHub,
-  autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
-  version = "4.24";
+buildGoModule (finalAttrs: {
   pname = "hebcal";
+  version = "5.9.0";
 
   src = fetchFromGitHub {
     owner = "hebcal";
     repo = "hebcal";
-    rev = "v${version}";
-    sha256 = "sha256-iWp2S3s8z/y4dZ66Ogqu7Yf4gTUvSS1J5F7d0ifRbcY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JtabO3/IM7Mh6zzO6Jwth1axnwOxIn/a3GQO9x3EHLw=";
   };
 
-  nativeBuildInputs = [ autoreconfHook ];
+  vendorHash = "sha256-PhJdUU+QivGuLwHuThL7c645mbAgl160sbZ8y7Dd02M=";
+
+  preBuild = ''
+    make dcity.go
+  '';
 
   doCheck = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://hebcal.github.io";
     description = "Perpetual Jewish Calendar";
     longDescription = "Hebcal is a program which prints out the days in the Jewish calendar for a given Gregorian year. Hebcal is fairly flexible in terms of which events in the Jewish calendar it displays.";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.hhm ];
-    platforms = platforms.all;
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.hhm ];
+    platforms = lib.platforms.all;
     mainProgram = "hebcal";
   };
-}
+})
