From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] mate.mate-power-manager: fix cross build
Date: Mon, 20 Jan 2025 13:21:05 +0000
Message-ID: <375316.patch.680d96414519@nixpkgs.nixlore.dev>
In-Reply-To: <375316@nixpkgs.nixlore.dev>
References: <375316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375316/commits/680d96414519e86ac37b398f729cce5cbdfcf1a5
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/mate-power-manager/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/mate/mate-power-manager/default.nix b/pkgs/desktops/mate/mate-power-manager/default.nix
index 4ab93fe63024..169edf501818 100644
--- a/pkgs/desktops/mate/mate-power-manager/default.nix
+++ b/pkgs/desktops/mate/mate-power-manager/default.nix
@@ -32,15 +32,16 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    dbus-glib # dbus-binding-tool
     gettext
+    itstool
     libtool
+    libxml2 # xmllint
     wrapGAppsHook3
   ];
 
   buildInputs = [
     glib
-    itstool
-    libxml2
     libcanberra-gtk3
     gtk3
     libsecret
