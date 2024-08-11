From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/93] gnome.gnome-online-miners: Remove
Date: Sun, 11 Aug 2024 14:13:32 +0000
Message-ID: <333917.patch.ef660a9c8642@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/ef660a9c864227c377674b991ce33c153fd0c9b5
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is abandoned upstream, it is mostly broken and has been removed from GNOME:
https://gitlab.gnome.org/GNOME/gnome-build-meta/-/merge_requests/1748
---
 .../desktops/gnome/gnome-online-miners.nix    |  40 +-----
 .../services/x11/desktop-managers/budgie.nix  |   1 -
 .../services/x11/desktop-managers/gnome.nix   |   1 -
 .../core/gnome-online-miners/default.nix      | 116 ------------------
 pkgs/desktops/gnome/default.nix               |   3 +-
 5 files changed, 5 insertions(+), 156 deletions(-)
 delete mode 100644 pkgs/desktops/gnome/core/gnome-online-miners/default.nix

diff --git a/nixos/modules/services/desktops/gnome/gnome-online-miners.nix b/nixos/modules/services/desktops/gnome/gnome-online-miners.nix
index 9496752ed3a2..3882b90ad78a 100644
--- a/nixos/modules/services/desktops/gnome/gnome-online-miners.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-online-miners.nix
@@ -1,41 +1,9 @@
 # GNOME Online Miners daemon.
 
-{ config, pkgs, lib, ... }:
+{ lib, ... }:
 
 {
-
-  meta = {
-    maintainers = lib.teams.gnome.members;
-  };
-
-  ###### interface
-
-  options = {
-
-    services.gnome.gnome-online-miners = {
-
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to enable GNOME Online Miners, a service that
-          crawls through your online content.
-        '';
-      };
-
-    };
-
-  };
-
-
-  ###### implementation
-
-  config = lib.mkIf config.services.gnome.gnome-online-miners.enable {
-
-    environment.systemPackages = [ pkgs.gnome.gnome-online-miners ];
-
-    services.dbus.packages = [ pkgs.gnome.gnome-online-miners ];
-
-  };
-
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "gnome" "gnome-online-miners" ] "It was broken for a while now.")
+  ];
 }
diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
index 987f114ec5e1..8e36b8cc3947 100644
--- a/nixos/modules/services/x11/desktop-managers/budgie.nix
+++ b/nixos/modules/services/x11/desktop-managers/budgie.nix
@@ -222,7 +222,6 @@ in {
 
     # For BCC's Online Accounts panel.
     services.gnome.gnome-online-accounts.enable = mkDefault true;
-    services.gnome.gnome-online-miners.enable = true;
 
     # For BCC's Printers panel.
     services.printing.enable = mkDefault true;
diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 11d5fcbfee23..74a78d2fefdd 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -266,7 +266,6 @@ in
       services.gnome.evolution-data-server.enable = true;
       services.gnome.gnome-keyring.enable = true;
       services.gnome.gnome-online-accounts.enable = mkDefault true;
-      services.gnome.gnome-online-miners.enable = true;
       services.gnome.tracker-miners.enable = mkDefault true;
       services.gnome.tracker.enable = mkDefault true;
       services.hardware.bolt.enable = mkDefault true;
diff --git a/pkgs/desktops/gnome/core/gnome-online-miners/default.nix b/pkgs/desktops/gnome/core/gnome-online-miners/default.nix
deleted file mode 100644
index 29f602898db3..000000000000
--- a/pkgs/desktops/gnome/core/gnome-online-miners/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{ lib, stdenv
-, fetchurl
-, fetchpatch
-, autoconf-archive
-, autoreconfHook
-, pkg-config
-, glib
-, gnome
-, libxml2
-, libgdata
-, grilo
-, libzapojit
-, grilo-plugins
-, gnome-online-accounts
-, libmediaart
-, tracker
-, gfbgraph
-, librest
-, libsoup
-, json-glib
-, gmp
-, openssl
-, dleyna-server
-, wrapGAppsHook3
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-online-miners";
-  version = "3.34.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-online-miners/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "1n2jz9i8a42zwxx5h8j2gdy6q1vyydh4vl00r0al7w8jzdh24p44";
-  };
-
-  patches = [
-    # Fix use after free
-    # https://gitlab.gnome.org/GNOME/gnome-online-miners/merge_requests/4
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-online-miners/commit/9eb57c6a8cd1a925c508646edae936eee0a8e46b.patch";
-      sha256 = "O1GRnzs33I0mFzrNDFkTGiBKstq5krYg7fwj60367TA=";
-    })
-
-    # Port to Tracker 3
-    # https://gitlab.gnome.org/GNOME/gnome-online-miners/merge_requests/3
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-online-miners/commit/2d3798252807cad9eb061ed2b37e35170c1a1daf.patch";
-      sha256 = "hwrkxroMpTfOwJAPkYQFdDCroZ2qSsvOgDetrJDig20=";
-    })
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-online-miners/commit/1548c0c527f0e4389047448d7d3b6cff55278c8e.patch";
-      sha256 = "U9w81c9Kze7kv5KHeGqvDeSNHzSayVrUG0XYsYMa1sg=";
-    })
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-online-miners/commit/941ebd8890c9ac4f75a1f58ccbea9731f46ad912.patch";
-      sha256 = "JHtDlZ54/BlSiUA3ROHfCTtTKSin3g6JNm8NS6pYML8=";
-    })
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-online-miners/commit/d1681a64bc3f65894af2549e3ba2bffbaf6f539a.patch";
-      sha256 = "9ZEatz5I81UAnjS1qCGWYDQQOxg/qp9Tg3xG/a+3goc=";
-    })
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/gnome-online-miners/commit/3d2af8785c84d6e50d8a8e6a2569a4b709184e94.patch";
-      sha256 = "7bdUE2k6g3Z8sdGYEb6pUm1/wbKDe4BHbylXUzfuTG0=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    # patch changes configure.ac
-    autoconf-archive
-    autoreconfHook
-
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    glib
-    libgdata
-    libxml2
-    libsoup
-    gmp
-    openssl
-    grilo
-    libzapojit
-    grilo-plugins
-    gnome-online-accounts
-    libmediaart
-    tracker
-    gfbgraph
-    json-glib
-    librest
-    dleyna-server
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=format-security" # https://gitlab.gnome.org/GNOME/gnome-online-miners/merge_requests/3/diffs#note_942747
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-online-miners";
-      attrPath = "gnome.gnome-online-miners";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://gitlab.gnome.org/Archive/gnome-online-miners";
-    description = "Set of crawlers that go through your online content and index them locally in Tracker";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 5cfe889da4aa..420e97015fd5 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -38,8 +38,6 @@ in
 
   gnome-initial-setup = callPackage ./core/gnome-initial-setup { };
 
-  gnome-online-miners = callPackage ./core/gnome-online-miners { };
-
   gnome-remote-desktop = callPackage ./core/gnome-remote-desktop { };
 
   gnome-session = callPackage ./core/gnome-session { };
@@ -177,6 +175,7 @@ in
 
   gedit = throw "The ‘gnome.gedit’ alias was removed. Please use ‘pkgs.gedit’ directly."; # converted to throw on 2023-12-27
   gnome-todo = throw "The ‘gnome.gnome-todo’ alias was removed. Please use ‘pkgs.endeavour’ directly."; # converted to throw on 2023-12-27
+  gnome-online-miners = throw "The ‘gnome.gnome-online-miners’ was removed, it was broken and abandoned."; # added on 2024-08-11.
 
   accerciser = lib.warn "The ‘gnome.accerciser’ was moved to top-level. Please use ‘pkgs.accerciser’ directly." pkgs.accerciser; # Added on 2024-06-22.
   adwaita-icon-theme = lib.warn "The ‘gnome.adwaita-icon-theme’ was moved to top-level. Please use ‘pkgs.adwaita-icon-theme’ directly." pkgs.adwaita-icon-theme; # Added on 2024-06-22.
