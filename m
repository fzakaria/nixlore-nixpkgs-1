From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dvdauthor: fix cross build
Date: Mon, 13 Jan 2025 14:17:20 +0000
Message-ID: <373460.patch.4fba2d74f12a@nixpkgs.nixlore.dev>
In-Reply-To: <373460@nixpkgs.nixlore.dev>
References: <373460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373460/commits/4fba2d74f12ac182ad2f6eff7a51ae98bca4cc0b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dv/dvdauthor/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dv/dvdauthor/package.nix b/pkgs/by-name/dv/dvdauthor/package.nix
index 2f5f423342b0..c4e8d2adfc0f 100644
--- a/pkgs/by-name/dv/dvdauthor/package.nix
+++ b/pkgs/by-name/dv/dvdauthor/package.nix
@@ -37,11 +37,18 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    libxml2 # xml2-config (only checked for, not used)
+  ];
+
+  # set *-config for cross builds
+  configureFlags = [
+    "FREETYPECONFIG=${lib.getExe' (lib.getDev freetype) "freetype-config"}"
+    "XML2_CONFIG=${lib.getExe' (lib.getDev libxml2) "xml2-config"}"
   ];
 
   meta = with lib; {
     description = "Tools for generating DVD files to be played on standalone DVD players";
-    homepage = "https://dvdauthor.sourceforge.net/";
+    homepage = "https://dvdauthor.sourceforge.net/"; # or https://github.com/ldo/dvdauthor
     license = licenses.gpl2;
     platforms = platforms.linux ++ platforms.darwin;
   };
