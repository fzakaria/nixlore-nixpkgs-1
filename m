From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] vista-fonts-cht: add missing hooks
Date: Mon, 03 Feb 2025 08:08:17 +0000
Message-ID: <379048.patch.674b249a6798@nixpkgs.nixlore.dev>
In-Reply-To: <379048@nixpkgs.nixlore.dev>
References: <379048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379048/commits/674b249a6798564dcfae7fe1ad8aecc6f5db45eb
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vista-fonts-cht/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vi/vista-fonts-cht/package.nix b/pkgs/by-name/vi/vista-fonts-cht/package.nix
index 593df81676f2..eeffdccd0455 100644
--- a/pkgs/by-name/vi/vista-fonts-cht/package.nix
+++ b/pkgs/by-name/vi/vista-fonts-cht/package.nix
@@ -11,16 +11,22 @@ stdenvNoCC.mkDerivation {
 
   src = fetchurl {
     url = "https://download.microsoft.com/download/7/6/b/76bd7a77-be02-47f3-8472-fa1de7eda62f/VistaFont_CHT.EXE";
-    sha256 = "sha256-fSnbbxlMPzbhFSQyKxQaS5paiWji8njK7tS8Eppsj6g=";
+    hash = "sha256-fSnbbxlMPzbhFSQyKxQaS5paiWji8njK7tS8Eppsj6g=";
   };
 
   nativeBuildInputs = [ cabextract ];
 
   unpackPhase = ''
+    runHook preUnpack
+
     cabextract --lowercase --filter '*.TTF' $src
+
+    runHook postUnpack
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/fonts/truetype
     cp *.ttf $out/share/fonts/truetype
 
@@ -29,17 +35,19 @@ stdenvNoCC.mkDerivation {
     mkdir -p $out/etc/fonts/conf.d
     substitute ${./no-op.conf} $out/etc/fonts/conf.d/30-msjhenghei.conf \
       --subst-var-by fontname "Microsoft JhengHei"
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "TrueType fonts from Microsoft Windows Vista For Traditional Chinese (Microsoft JhengHei)";
     homepage = "https://www.microsoft.com/typography/fonts/family.aspx";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ atkinschang ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ atkinschang ];
 
     # Set a non-zero priority to allow easy overriding of the
     # fontconfig configuration files.
     priority = 5;
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 }
