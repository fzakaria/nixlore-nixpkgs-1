From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] mate.mate-session-manager: fix cross build
Date: Mon, 20 Jan 2025 13:21:07 +0000
Message-ID: <375316.patch.1831171212a0@nixpkgs.nixlore.dev>
In-Reply-To: <375316@nixpkgs.nixlore.dev>
References: <375316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375316/commits/1831171212a0d37de29d1978f09760b78819288d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/mate-session-manager/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/mate/mate-session-manager/default.nix b/pkgs/desktops/mate/mate-session-manager/default.nix
index e71cc1b76ea4..9a3ea4de1077 100644
--- a/pkgs/desktops/mate/mate-session-manager/default.nix
+++ b/pkgs/desktops/mate/mate-session-manager/default.nix
@@ -40,8 +40,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    dbus-glib # dbus-binding-tool
     gettext
-    xtrans
     wrapGAppsHook3
   ];
 
@@ -56,6 +56,7 @@ stdenv.mkDerivation rec {
     hicolor-icon-theme
     libepoxy
     polkit
+    xtrans
   ];
 
   enableParallelBuilding = true;
