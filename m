From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] vista-fonts: add missing hooks
Date: Mon, 03 Feb 2025 08:08:15 +0000
Message-ID: <379048.patch.b07df3f3ae0f@nixpkgs.nixlore.dev>
In-Reply-To: <379048@nixpkgs.nixlore.dev>
References: <379048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379048/commits/b07df3f3ae0f90ab8c9616bc0ee188cac4c8314e
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vista-fonts/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vista-fonts/package.nix b/pkgs/by-name/vi/vista-fonts/package.nix
index d6f88cc17710..44d2551ce72b 100644
--- a/pkgs/by-name/vi/vista-fonts/package.nix
+++ b/pkgs/by-name/vi/vista-fonts/package.nix
@@ -11,18 +11,24 @@ stdenvNoCC.mkDerivation {
 
   src = fetchurl {
     url = "mirror://sourceforge/mscorefonts2/cabs/PowerPointViewer.exe";
-    sha256 = "07vhjdw8iip7gxk6wvp4myhvbn9619g10j9qvpbzz4ihima57ry4";
+    hash = "sha256-xOdTVI0wkv/X3ThJEF4KJtm1oa/kbm5mf+fGiHiTcB8=";
   };
 
   nativeBuildInputs = [ cabextract ];
 
   unpackPhase = ''
+    runHook preUnpack
+
     cabextract --lowercase --filter ppviewer.cab $src
     cabextract --lowercase --filter '*.TTF' ppviewer.cab
     cabextract --lowercase --filter '*.TTC' ppviewer.cab
+
+    runHook postUnpack
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/fonts/truetype
     cp *.ttf *.ttc $out/share/fonts/truetype
 
@@ -33,6 +39,8 @@ stdenvNoCC.mkDerivation {
       substitute ${./no-op.conf} $out/etc/fonts/conf.d/30-''${name,,}.conf \
         --subst-var-by fontname $name
     done
+
+    runHook postInstall
   '';
 
   meta = {
