From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crypto-org-wallet: 0.1.1 -> 1.5.1
Date: Fri, 18 Apr 2025 00:06:11 +0000
Message-ID: <399621.patch.677814756586@nixpkgs.nixlore.dev>
In-Reply-To: <399621@nixpkgs.nixlore.dev>
References: <399621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399621/commits/67781475658634f92e1d09a503a716982011842f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crypto-org-wallet/package.nix | 34 +++++++++----------
 1 file changed, 16 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/cr/crypto-org-wallet/package.nix b/pkgs/by-name/cr/crypto-org-wallet/package.nix
index 8d9dd44be874..1456085acbd6 100644
--- a/pkgs/by-name/cr/crypto-org-wallet/package.nix
+++ b/pkgs/by-name/cr/crypto-org-wallet/package.nix
@@ -5,33 +5,31 @@
   imagemagick,
 }:
 
-let
+appimageTools.wrapAppImage rec {
   pname = "chain-desktop-wallet";
-  version = "0.1.1";
+  version = "1.5.1";
 
-  src = fetchurl {
-    url = "https://github.com/crypto-com/${pname}/releases/download/v${version}/${pname}-${version}-x86_64.AppImage";
-    sha256 = "12076hf8dlz0hg1pb2ixwlslrh8gi6s1iawnvhnn6vz4jmjvq356";
+  src = appimageTools.extractType2 {
+    inherit pname version;
+    src = fetchurl {
+      url = "https://github.com/crypto-com/chain-desktop-wallet/releases/download/v${version}/Crypto.com-DeFi-Desktop-Wallet-${version}.AppImage";
+      hash = "sha256-dXJMU6abg31ZyETKl5Hh6fxn1Gd1FbSHGJh1z0R7XPM=";
+    };
   };
 
-  appimageContents = appimageTools.extractType2 { inherit pname version src; };
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-    ${imagemagick}/bin/convert ${appimageContents}/${pname}.png -resize 512x512 ${pname}_512.png
-    install -m 444 -D ${pname}_512.png $out/share/icons/hicolor/512x512/apps/${pname}.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname} %U'
+    install -m 444 -D ${src}/chain-desktop-wallet.desktop $out/share/applications/chain-desktop-wallet.desktop
+    ${imagemagick}/bin/magick ${src}/chain-desktop-wallet.png -resize 512x512 chain-desktop-wallet_512.png
+    install -m 444 -D chain-desktop-wallet_512.png $out/share/icons/hicolor/512x512/apps/chain-desktop-wallet.png
+    substituteInPlace $out/share/applications/chain-desktop-wallet.desktop \
+      --replace-fail "Exec=AppRun --no-sandbox %U" "Exec=chain-desktop-wallet %U"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Crypto.org Chain desktop wallet (Beta)";
     homepage = "https://github.com/crypto-com/chain-desktop-wallet";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ th0rgal ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ th0rgal ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "chain-desktop-wallet";
   };
