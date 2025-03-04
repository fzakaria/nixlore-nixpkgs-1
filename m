From: "Benoit de Chezelles" <benoit.dechezelles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi: add IME support
Date: Tue, 04 Mar 2025 23:27:28 +0000
Message-ID: <387135.patch.5e38027890fa@nixpkgs.nixlore.dev>
In-Reply-To: <387135@nixpkgs.nixlore.dev>
References: <387135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387135/commits/5e38027890fa368b7de5fb3b4b0788674156168f
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
index d0cd80aa7da3..b26b4ff60221 100644
--- a/pkgs/applications/misc/rofi/default.nix
+++ b/pkgs/applications/misc/rofi/default.nix
@@ -11,6 +11,7 @@
   git,
   cairo,
   libxcb,
+  xcb-imdkit,
   xcb-util-cursor,
   xcbutilkeysyms,
   xcbutil,
@@ -64,6 +65,7 @@ stdenv.mkDerivation rec {
     check
     libstartup_notification
     libxcb
+    xcb-imdkit
     xcb-util-cursor
     xcbutilkeysyms
     xcbutil
@@ -72,6 +74,8 @@ stdenv.mkDerivation rec {
     which
   ];
 
+  mesonFlags = [ "-Dimdkit=true" ];
+
   doCheck = false;
 
   meta = with lib; {
