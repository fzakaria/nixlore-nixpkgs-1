From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] pantheon.switchboard-plug-onlineaccounts: fix cross build
Date: Sat, 11 Jan 2025 14:11:58 +0000
Message-ID: <372938.patch.942c3a28740e@nixpkgs.nixlore.dev>
In-Reply-To: <372938@nixpkgs.nixlore.dev>
References: <372938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372938/commits/942c3a28740e3d4bfebed925beddb3bfebbffe6f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pantheon/apps/switchboard-plugs/onlineaccounts/default.nix  | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/onlineaccounts/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/onlineaccounts/default.nix
index 51074196553b..d2d6136bf8d2 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/onlineaccounts/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/onlineaccounts/default.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    glib # glib-compile-resources
+    gtk4 # gtk-update-icon-cache
     meson
     ninja
     pkg-config
