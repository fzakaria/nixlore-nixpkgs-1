From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] telepathy-gabble: drop
Date: Sun, 20 Apr 2025 10:36:09 +0000
Message-ID: <400308.patch.468c8e580c60@nixpkgs.nixlore.dev>
In-Reply-To: <400308@nixpkgs.nixlore.dev>
References: <400308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400308/commits/468c8e580c605d6e0c6e55fe50d3826e114eb29b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #398783
Part of #371265
---
 pkgs/by-name/te/telepathy-gabble/package.nix | 64 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 2 files changed, 1 insertion(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/te/telepathy-gabble/package.nix

diff --git a/pkgs/by-name/te/telepathy-gabble/package.nix b/pkgs/by-name/te/telepathy-gabble/package.nix
deleted file mode 100644
index 560d83c604bb..000000000000
--- a/pkgs/by-name/te/telepathy-gabble/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libxslt,
-  telepathy-glib,
-  python3,
-  libxml2,
-  dbus-glib,
-  dbus,
-  sqlite,
-  libsoup_2_4,
-  libnice,
-  gnutls,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "telepathy-gabble";
-  version = "0.18.4";
-
-  src = fetchurl {
-    url = "https://telepathy.freedesktop.org/releases/telepathy-gabble/telepathy-gabble-${version}.tar.gz";
-    sha256 = "174nlkqm055vrhv11gy73m20jbsggcb0ddi51c7s9m3j5ibr2p0i";
-  };
-
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/archlinux/svntogit-packages/raw/edcf78c831894000f2fbfd3e5818e363911c746a/trunk/telepathy-gabble-0.18.4-python3.patch";
-      hash = "sha256-bvcZW6gbCNogqwPDaXHTbohe7c2GAYjXeHGyBEDVsB4=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    libxslt
-    python3
-  ];
-  buildInputs = [
-    libxml2
-    dbus-glib
-    sqlite
-    libsoup_2_4
-    libnice
-    telepathy-glib
-    gnutls
-  ];
-
-  nativeCheckInputs = [ dbus ];
-
-  configureFlags = [ "--with-ca-certificates=/etc/ssl/certs/ca-certificates.crt" ];
-
-  enableParallelBuilding = true;
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Jabber/XMPP connection manager for the Telepathy framework";
-    mainProgram = "telepathy-gabble-xmpp-console";
-    homepage = "https://telepathy.freedesktop.org/components/telepathy-gabble/";
-    license = licenses.lgpl21Plus;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index aa0766c69c8d..87b13b54012c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1705,6 +1705,7 @@ mapAliases {
   teamspeak_client = teamspeak3; # Added 2024-11-07
   teamspeak5_client = teamspeak6-client; # Added 2025-01-29
   teck-programmer = throw "teck-programmer was removed because it was broken and unmaintained"; # added 2024-08-23
+  telepathy-gabble = throw "'telepathy-gabble' has been removed as it was unmaintained, unused, broken and used outdated libraries"; # Added 2025-04-20
   telepathy-logger = throw "'telepathy-logger' has been removed as it was unmaintained, unused and broken"; # Added 2025-04-20
   teleport_13 = throw "teleport 13 has been removed as it is EOL. Please upgrade to Teleport 14 or later"; # Added 2024-05-26
   teleport_14 = throw "teleport 14 has been removed as it is EOL. Please upgrade to Teleport 15 or later"; # Added 2024-10-18
