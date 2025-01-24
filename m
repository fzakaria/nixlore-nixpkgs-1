From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] positron-bin: 2024.11.0-116 -> 2025.02.0-79
Date: Fri, 24 Jan 2025 16:26:27 +0000
Message-ID: <376434.patch.9c5696c57b84@nixpkgs.nixlore.dev>
In-Reply-To: <376434@nixpkgs.nixlore.dev>
References: <376434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376434/commits/9c5696c57b84e1b9ba49430f646effb059819973
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/positron-bin/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index c600d2525aeb..ab2d5233fdf9 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -21,7 +21,7 @@
 }:
 let
   pname = "positron-bin";
-  version = "2024.11.0-116";
+  version = "2025.02.0-79";
 in
 stdenv.mkDerivation {
   inherit version pname;
@@ -30,12 +30,12 @@ stdenv.mkDerivation {
     if stdenv.hostPlatform.isDarwin then
       fetchurl {
         url = "https://github.com/posit-dev/positron/releases/download/${version}/Positron-${version}.dmg";
-        hash = "sha256-5Ym42InDgFLGdZk0LYV1H0eC5WzmsYToG1KLdiGgTto=";
+        hash = "sha256-eqThNxOLxxoysOaYQPwGFFG7tCESBDERxbYzwBoIbxI=";
       }
     else
       fetchurl {
-        url = "https://github.com/posit-dev/positron/releases/download/${version}/Positron-${version}.deb";
-        hash = "sha256-pE25XVYFW8WwyQ7zmox2mmXy6ZCSaXk2gSnPimg7xtU=";
+        url = "https://github.com/posit-dev/positron/releases/download/${version}/Positron-${version}-x64.deb";
+        hash = "sha256-XJ5otDdqMGKitCl6oSECT8al6ZE/MEBrt/EE2wS/Ayg=";
       };
 
   buildInputs =
@@ -99,8 +99,8 @@ stdenv.mkDerivation {
         install -m 444 -D usr/share/applications/positron.desktop "$out/share/applications/positron.desktop"
         substituteInPlace "$out/share/applications/positron.desktop" \
           --replace-fail \
-          "Icon=com.visualstudio.code.oss" \
-          "Icon=$out/share/pixmaps/com.visualstudio.code.oss.png" \
+          "Icon=co.posit.positron" \
+          "Icon=$out/share/pixmaps/co.posit.positron.png" \
           --replace-fail \
           "Exec=/usr/share/positron/positron %F" \
           "Exec=$out/share/positron/.positron-wrapped %F" \
