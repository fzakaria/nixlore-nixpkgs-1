From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] mate.mate-control-center: fix cross build
Date: Mon, 20 Jan 2025 13:21:01 +0000
Message-ID: <375316.patch.cd1716dad3f0@nixpkgs.nixlore.dev>
In-Reply-To: <375316@nixpkgs.nixlore.dev>
References: <375316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375316/commits/cd1716dad3f005f29d3dede090a94a2e5ca0e174
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/mate/mate-control-center/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/mate/mate-control-center/default.nix b/pkgs/desktops/mate/mate-control-center/default.nix
index 6d123dc7c4d2..feea2ed6dc9e 100644
--- a/pkgs/desktops/mate/mate-control-center/default.nix
+++ b/pkgs/desktops/mate/mate-control-center/default.nix
@@ -45,13 +45,13 @@ stdenv.mkDerivation rec {
     pkg-config
     gettext
     itstool
+    libxml2 # xmllint
     desktop-file-utils
     wrapGAppsHook3
   ];
 
   buildInputs = [
     accountsservice
-    libxml2
     dbus-glib
     libxklavier
     libcanberra-gtk3
