From: "Boris Petrov" <boris.v.petrov@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] pixelorama: copy icon during install phase
Date: Thu, 04 Jul 2024 18:17:27 +0000
Message-ID: <324629.patch.3cfacf288ac5@nixpkgs.nixlore.dev>
In-Reply-To: <324629@nixpkgs.nixlore.dev>
References: <324629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324629/commits/3cfacf288ac55ea44d0d9d73ac55de6d87804319
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying the icon to `share/icons` allows for DEs such as KDE or
GNOME to pick it up and show it in desktop entries.
---
 pkgs/applications/editors/pixelorama/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/pixelorama/default.nix b/pkgs/applications/editors/pixelorama/default.nix
index c82f3a703b22..59be19eaab55 100644
--- a/pkgs/applications/editors/pixelorama/default.nix
+++ b/pkgs/applications/editors/pixelorama/default.nix
@@ -69,6 +69,7 @@ in stdenv.mkDerivation (finalAttrs: {
     install -D -m 755 -t $out/libexec ./build/pixelorama
     install -D -m 644 -t $out/libexec ./build/pixelorama.pck
     install -D -m 644 -t $out/share/applications ./Misc/Linux/com.orama_interactive.Pixelorama.desktop
+    install -D -m 644 -T ./assets/graphics/icons/icon.png $out/share/icons/hicolor/256x256/apps/pixelorama.png
     install -d -m 755 $out/bin
     ln -s $out/libexec/pixelorama $out/bin/pixelorama
 
