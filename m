From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnome.gnome-user-share: Fix eval with allowAliases = false
Date: Thu, 04 Jan 2024 18:32:55 +0000
Message-ID: <278744.patch.e2caaf1f8c4d@nixpkgs.nixlore.dev>
In-Reply-To: <278744@nixpkgs.nixlore.dev>
References: <278744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278744/commits/e2caaf1f8c4dc5f10582035501892ba6050dbaf1
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/gnome-user-share/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/core/gnome-user-share/default.nix b/pkgs/desktops/gnome/core/gnome-user-share/default.nix
index 2a09ef1ae2b0..ece93553ac0c 100644
--- a/pkgs/desktops/gnome/core/gnome-user-share/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-user-share/default.nix
@@ -4,17 +4,20 @@
 , meson
 , ninja
 , fetchurl
-, apacheHttpd
+, apacheHttpdPackages
 , pkg-config
 , glib
 , libxml2
 , systemd
 , wrapGAppsHook
 , itstool
-, mod_dnssd
 , gnome
 }:
 
+let
+  inherit (apacheHttpdPackages) apacheHttpd mod_dnssd;
+in
+
 stdenv.mkDerivation rec {
   pname = "gnome-user-share";
   version = "43.0";
