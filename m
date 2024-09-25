From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdg-desktop-portal-cosmic: copy icons, portal.conf to $out/share
Date: Wed, 25 Sep 2024 18:55:12 +0000
Message-ID: <344502.patch.ad2bf67e8f87@nixpkgs.nixlore.dev>
In-Reply-To: <344502@nixpkgs.nixlore.dev>
References: <344502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344502/commits/ad2bf67e8f879112a61b6279a6277978df9cd54c
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
index 28e1fb455518..70524b3ce13e 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
@@ -65,8 +65,10 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
-    mkdir -p $out/share/{dbus-1/services,xdg-desktop-portal/portals}
+    mkdir -p $out/share/{dbus-1/services,icons,xdg-desktop-portal/portals}
+    cp -r data/icons $out/share/icons/hicolor
     cp data/*.service $out/share/dbus-1/services/
+    cp data/cosmic-portals.conf $out/share/xdg-desktop-portal/
     cp data/cosmic.portal $out/share/xdg-desktop-portal/portals/
   '';
 
