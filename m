From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] imagej: remove absolute path in desktop entry
Date: Mon, 14 Oct 2024 19:07:15 +0000
Message-ID: <348601.patch.585974607b26@nixpkgs.nixlore.dev>
In-Reply-To: <348601@nixpkgs.nixlore.dev>
References: <348601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348601/commits/585974607b263d2f6109531f2477c3eebea71499
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/im/imagej/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/im/imagej/package.nix b/pkgs/by-name/im/imagej/package.nix
index 37fed43765ea..53c984c96132 100644
--- a/pkgs/by-name/im/imagej/package.nix
+++ b/pkgs/by-name/im/imagej/package.nix
@@ -62,8 +62,6 @@ in stdenv.mkDerivation rec {
       --add-flags "-jar $out/share/java/ij.jar -ijpath $out/share"
 
     install -Dm644 ${icon} $out/share/icons/hicolor/128x128/apps/imagej.png
-    substituteInPlace $out/share/applications/ImageJ.desktop \
-      --replace Exec=imagej Exec=$out/bin/imagej
   '';
 
   meta = with lib; {
