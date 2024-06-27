From: "Ch.-David" <droper@analphabet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xfce.xfce4-settings: add integration with colord
Date: Thu, 27 Jun 2024 20:48:22 +0000
Message-ID: <323010.patch.71b155003f76@nixpkgs.nixlore.dev>
In-Reply-To: <323010@nixpkgs.nixlore.dev>
References: <323010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323010/commits/71b155003f769b51fad553b53e186ef2c28fedad
X-GitHub-Login: jobs62
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/xfce4-settings/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-settings/default.nix b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
index 2979824f12b2..4c32a5506dbd 100644
--- a/pkgs/desktops/xfce/core/xfce4-settings/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
@@ -9,8 +9,11 @@
 , libxfce4util
 , libxklavier
 , upower
+, withUpower ? true
 , xfconf
 , xf86inputlibinput
+, colord
+, withColord ? false
 }:
 
 mkXfceDerivation {
@@ -29,15 +32,18 @@ mkXfceDerivation {
     libxfce4ui
     libxfce4util
     libxklavier
-    upower
     xf86inputlibinput
     xfconf
-  ];
+  ]
+  ++ lib.optional withUpower [ upower.dev ]
+  ++ lib.optional withColord [ colord.dev ];
 
   configureFlags = [
     "--enable-pluggable-dialogs"
     "--enable-sound-settings"
-  ];
+  ]
+  ++ lib.optional withUpower [ "--enable-upower-glib" ]
+  ++ lib.optional withColord [ "--enable-colord" ];
 
   meta = with lib; {
     description = "Settings manager for Xfce";
