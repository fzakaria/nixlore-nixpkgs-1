From: "Ch.-David" <droper@analphabet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: apply suggestions for #323010
Date: Thu, 27 Jun 2024 20:48:23 +0000
Message-ID: <323010.patch.baa17b510a4a@nixpkgs.nixlore.dev>
In-Reply-To: <323010@nixpkgs.nixlore.dev>
References: <323010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323010/commits/baa17b510a4abe3cfe502dcbba61a84c82c66a37
X-GitHub-Login: jobs62
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/xfce4-settings/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-settings/default.nix b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
index 4c32a5506dbd..05923da38aeb 100644
--- a/pkgs/desktops/xfce/core/xfce4-settings/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
@@ -13,7 +13,7 @@
 , xfconf
 , xf86inputlibinput
 , colord
-, withColord ? false
+, withColord ? true
 }:
 
 mkXfceDerivation {
@@ -35,15 +35,15 @@ mkXfceDerivation {
     xf86inputlibinput
     xfconf
   ]
-  ++ lib.optional withUpower [ upower.dev ]
-  ++ lib.optional withColord [ colord.dev ];
+  ++ lib.optionals withUpower [ upower ]
+  ++ lib.optionals withColord [ colord ];
 
   configureFlags = [
     "--enable-pluggable-dialogs"
     "--enable-sound-settings"
   ]
-  ++ lib.optional withUpower [ "--enable-upower-glib" ]
-  ++ lib.optional withColord [ "--enable-colord" ];
+  ++ lib.optionals withUpower [ "--enable-upower-glib" ]
+  ++ lib.optionals withColord [ "--enable-colord" ];
 
   meta = with lib; {
     description = "Settings manager for Xfce";
