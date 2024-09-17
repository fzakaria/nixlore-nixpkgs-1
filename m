From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.switchboard-plug-network: fix cross compilation
Date: Tue, 17 Sep 2024 21:28:01 +0000
Message-ID: <342648.patch.902b9fff95ed@nixpkgs.nixlore.dev>
In-Reply-To: <342648@nixpkgs.nixlore.dev>
References: <342648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342648/commits/902b9fff95ed3ebe0be04558477b21974d775f17
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pantheon/apps/switchboard-plugs/network/default.nix       | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/network/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/network/default.nix
index 88fcef2ddef4..0f90c2af545d 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/network/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/network/default.nix
@@ -9,6 +9,7 @@
 , vala
 , libadwaita
 , libgee
+, gettext
 , granite7
 , gtk4
 , networkmanager
@@ -36,6 +37,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    gettext
     meson
     ninja
     pkg-config
@@ -52,6 +54,8 @@ stdenv.mkDerivation rec {
     switchboard
   ];
 
+  strictDeps = true;
+
   passthru = {
     updateScript = nix-update-script { };
   };
