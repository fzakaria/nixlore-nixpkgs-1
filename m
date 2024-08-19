From: "Matteo Pacini" <matteo@codecraft.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] widelands: darwin support
Date: Mon, 19 Aug 2024 17:01:58 +0000
Message-ID: <335858.patch.e9690f629530@nixpkgs.nixlore.dev>
In-Reply-To: <335858@nixpkgs.nixlore.dev>
References: <335858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335858/commits/e9690f6295300636a36f57498c197bf34b494307
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/widelands/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/widelands/default.nix b/pkgs/games/widelands/default.nix
index 0be50f2b8be1..11e6db9c687e 100644
--- a/pkgs/games/widelands/default.nix
+++ b/pkgs/games/widelands/default.nix
@@ -24,6 +24,7 @@
 , libSM
 , libICE
 , libXext
+, darwin
 }:
 
 stdenv.mkDerivation rec {
@@ -71,16 +72,19 @@ stdenv.mkDerivation rec {
     asio
     libSM  # XXX: these should be propagated by SDL2?
     libICE
-    libXext
-  ];
+  ]
+  ++ lib.optional stdenv.isLinux libXext
+  ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    Cocoa
+  ]);
 
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.isLinux ''
     install -Dm444 -t $out/share/applications ../xdg/org.widelands.Widelands.desktop
 
     for s in 16 32 48 64 128; do
       install -Dm444 ../data/images/logos/wl-ico-''${s}.png $out/share/icons/hicolor/''${s}x''${s}/org.widelands.Widelands.png
     done
-
+  '' + ''
     installManPage ../xdg/widelands.6
   '';
 
@@ -96,7 +100,7 @@ stdenv.mkDerivation rec {
     mainProgram = "widelands";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ raskin jcumming ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     hydraPlatforms = [ ];
   };
 }
