From: "Boris Petrov" <boris.v.petrov@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixelorama: copy icon during install phase
Date: Fri, 12 Jul 2024 19:13:17 +0000
Message-ID: <326631.patch.9c27e1d6fdb1@nixpkgs.nixlore.dev>
In-Reply-To: <326631@nixpkgs.nixlore.dev>
References: <326631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326631/commits/9c27e1d6fdb1b4df873fce9400a50cd52c9e8f0f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying the icon to `share/icons` allows for DEs such as KDE or
GNOME to pick it up and show it in desktop entries.

(cherry picked from commit 3cfacf288ac55ea44d0d9d73ac55de6d87804319)
---
 pkgs/applications/editors/pixelorama/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/pixelorama/default.nix b/pkgs/applications/editors/pixelorama/default.nix
index b4719dcd4fbb..9f9900a092a7 100644
--- a/pkgs/applications/editors/pixelorama/default.nix
+++ b/pkgs/applications/editors/pixelorama/default.nix
@@ -69,6 +69,7 @@ in stdenv.mkDerivation (finalAttrs: {
     install -D -m 755 -t $out/libexec ./build/pixelorama
     install -D -m 644 -t $out/libexec ./build/pixelorama.pck
     install -D -m 644 -t $out/share/applications ./Misc/Linux/com.orama_interactive.Pixelorama.desktop
+    install -D -m 644 -T ./assets/graphics/icons/icon.png $out/share/icons/hicolor/256x256/apps/pixelorama.png
     install -d -m 755 $out/bin
     ln -s $out/libexec/pixelorama $out/bin/pixelorama
 
