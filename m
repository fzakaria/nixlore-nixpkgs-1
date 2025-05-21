From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] midori: drop
Date: Wed, 21 May 2025 12:16:08 +0000
Message-ID: <409393.patch.e8bf3e2fb5cb@nixpkgs.nixlore.dev>
In-Reply-To: <409393@nixpkgs.nixlore.dev>
References: <409393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409393/commits/e8bf3e2fb5cb75f5eb3cb07c1dac1aaacd0e907e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package is broken for a while and upstream project
seems to have been re-oriented to a Firefox fork.
See https://github.com/midori-browser/core/issues/468

Closes #374354

(cherry picked from commit f492075c533da70721c28e29d4442d30050373a1)
---
 nixos/tests/custom-ca.nix                    |  8 +--
 pkgs/by-name/mi/midori-unwrapped/package.nix | 72 --------------------
 pkgs/top-level/aliases.nix                   |  2 +
 pkgs/top-level/all-packages.nix              |  2 -
 4 files changed, 4 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/by-name/mi/midori-unwrapped/package.nix

diff --git a/nixos/tests/custom-ca.nix b/nixos/tests/custom-ca.nix
index b246f5b9ba57..e6aa31b5845a 100644
--- a/nixos/tests/custom-ca.nix
+++ b/nixos/tests/custom-ca.nix
@@ -1,6 +1,6 @@
 # Checks that `security.pki` options are working in curl and the main browser
-# engines: Gecko (via Firefox), Chromium, QtWebEngine (via qutebrowser) and
-# WebKitGTK (via Midori). The test checks that certificates issued by a custom
+# engines: Gecko (via Firefox), Chromium, QtWebEngine (via qutebrowser).
+# The test checks that certificates issued by a custom
 # trusted CA are accepted but those from an unknown CA are rejected.
 
 {
@@ -210,8 +210,4 @@ in
     args = "-T";
     error = "Certificate error";
   };
-  midori = {
-    args = "-p";
-    error = "Security";
-  };
 }
diff --git a/pkgs/by-name/mi/midori-unwrapped/package.nix b/pkgs/by-name/mi/midori-unwrapped/package.nix
deleted file mode 100644
index 906354905354..000000000000
--- a/pkgs/by-name/mi/midori-unwrapped/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  ninja,
-  pkg-config,
-  intltool,
-  vala,
-  wrapGAppsHook3,
-  gcr,
-  libpeas,
-  gtk3,
-  webkitgtk_4_0,
-  sqlite,
-  gsettings-desktop-schemas,
-  libsoup_2_4,
-  glib-networking,
-  json-glib,
-  libarchive,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "midori";
-  version = "9.0";
-
-  src = fetchurl {
-    url = "https://github.com/midori-browser/core/releases/download/v${version}/midori-v${version}.tar.gz";
-    sha256 = "05i04qa83dnarmgkx4xsk6fga5lw1lmslh4rb3vhyyy4ala562jy";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    intltool
-    ninja
-    pkg-config
-    vala
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    (libsoup_2_4.override { gnomeSupport = true; })
-    gcr
-    glib-networking
-    gsettings-desktop-schemas
-    gtk3
-    libpeas
-    sqlite
-    webkitgtk_4_0
-    json-glib
-    libarchive
-  ];
-
-  passthru = {
-    inherit gtk3;
-    applicationName = "Midori";
-  };
-
-  meta = with lib; {
-    description = "Lightweight WebKitGTK web browser";
-    mainProgram = "midori";
-    homepage = "https://github.com/midori-browser/core";
-    license = with licenses; [ lgpl21Plus ];
-    platforms = with platforms; linux;
-    maintainers = with maintainers; [
-      raskin
-      ramkromberg
-    ];
-    # https://github.com/NixOS/nixpkgs/issues/374354
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ebcb361d6974..c8ce0a34d4da 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1209,6 +1209,8 @@ mapAliases {
   micropad = throw "micropad has been removed, since it was unmaintained and blocked the Electron 27 removal."; # Added 2025-02-24
   microsoft-edge = throw "microsoft-edge has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
   microsoft_gsl = microsoft-gsl; # Added 2023-05-26
+  midori = throw "'midori' original project has been abandonned upstream and the package was broken for a while in nixpkgs"; # Added 2025-05-19
+  midori-unwrapped = midori; # Added 2025-05-19
   MIDIVisualizer = midivisualizer; # Added 2024-06-12
   mikutter = throw "'mikutter' has been removed because the package was broken and had no maintainers"; # Added 2024-10-01
   mime-types = mailcap; # Added 2022-01-21
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 923362d9092c..5c2bd51149a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13268,8 +13268,6 @@ with pkgs;
 
   michabo = libsForQt5.callPackage ../applications/misc/michabo { };
 
-  midori = wrapFirefox midori-unwrapped { };
-
   miniaudicle = qt6Packages.callPackage ../applications/audio/miniaudicle { };
 
   minitube = libsForQt5.callPackage ../applications/video/minitube { };
