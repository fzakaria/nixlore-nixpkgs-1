From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] markets: drop
Date: Thu, 17 Apr 2025 11:43:58 +0000
Message-ID: <399448.patch.730e0fdc523a@nixpkgs.nixlore.dev>
In-Reply-To: <399448@nixpkgs.nixlore.dev>
References: <399448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399448/commits/730e0fdc523a6d02596a54ab0b4c7644fa90207e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo [1] was archived a while ago.
The nix package depended on various outdated libs, such as libsoup_2_4.
The nix package was not the latest version released upstream,
despite that final release happening in 2023.
This likely means noone actually cares about the package anymore.

[1] https://github.com/tomasz-oponowicz
---
 pkgs/by-name/ma/markets/package.nix | 70 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/ma/markets/package.nix

diff --git a/pkgs/by-name/ma/markets/package.nix b/pkgs/by-name/ma/markets/package.nix
deleted file mode 100644
index b06f5fa4fd32..000000000000
--- a/pkgs/by-name/ma/markets/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  desktop-file-utils,
-  glib,
-  gtk3,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  vala,
-  wrapGAppsHook3,
-  glib-networking,
-  gobject-introspection,
-  json-glib,
-  libgee,
-  libhandy,
-  libsoup_2_4,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "markets";
-  version = "0.5.4";
-
-  src = fetchFromGitHub {
-    owner = "bitstower";
-    repo = "markets";
-    rev = version;
-    sha256 = "sha256-/g/r/1i69PmPND40zIID3Nun0I4ZFT1EFoNf1qprBjI=";
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    glib
-    gtk3
-    meson
-    ninja
-    pkg-config
-    python3
-    vala
-    wrapGAppsHook3
-    gobject-introspection
-  ];
-  buildInputs = [
-    glib
-    glib-networking
-    gtk3
-    json-glib
-    libgee
-    libhandy
-    libsoup_2_4
-  ];
-
-  postPatch = ''
-    patchShebangs build-aux/meson/postinstall.py
-  '';
-
-  postInstall = ''
-    ln -s bitstower-markets $out/bin/markets
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/bitstower/markets";
-    description = "Stock, currency and cryptocurrency tracker";
-    maintainers = with maintainers; [ qyliss ];
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6671271001d2..51c2c30cbf81 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1112,6 +1112,7 @@ mapAliases {
       fonts.packages = [ ... ] ++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.maple-mono)
   '';
 
+  markets = throw "'markets' has been removed as it was archived upstream in 2023"; # Added 2025-04-17
   marwaita-manjaro = lib.warnOnInstantiate "marwaita-manjaro has been renamed to marwaita-teal" marwaita-teal; # Added 2024-07-08
   marwaita-peppermint = lib.warnOnInstantiate "marwaita-peppermint has been renamed to marwaita-red" marwaita-red; # Added 2024-07-01
   marwaita-ubuntu = lib.warnOnInstantiate "marwaita-ubuntu has been renamed to marwaita-orange" marwaita-orange; # Added 2024-07-08
