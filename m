From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] networkmanager-strongswan: rename from networkmanager_strongswan
Date: Sun, 29 Jun 2025 16:26:02 +0000
Message-ID: <421042.patch.312015eaafbc@nixpkgs.nixlore.dev>
In-Reply-To: <421042@nixpkgs.nixlore.dev>
References: <421042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421042/commits/312015eaafbc3af80571bd68c465a6929cf710de
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to follow the same structure as all other nm plugins.
---
 .../services/networking/networkmanager.nix    |  2 +-
 .../ne/networkmanager-strongswan/package.nix  | 63 +++++++++++++++++++
 .../ne/networkmanager_strongswan/package.nix  | 63 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 65 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/ne/networkmanager-strongswan/package.nix
 delete mode 100644 pkgs/by-name/ne/networkmanager_strongswan/package.nix

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 2dfe39127cc8..f851f2428723 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -526,7 +526,7 @@ in
       "networking"
       "networkmanager"
       "enableStrongSwan"
-    ] "Pass `pkgs.networkmanager_strongswan` into `networking.networkmanager.plugins` instead.")
+    ] "Pass `pkgs.networkmanager-strongswan` into `networking.networkmanager.plugins` instead.")
     (mkRemovedOptionModule [
       "networking"
       "networkmanager"
diff --git a/pkgs/by-name/ne/networkmanager-strongswan/package.nix b/pkgs/by-name/ne/networkmanager-strongswan/package.nix
new file mode 100644
index 000000000000..5d0b6ae110e8
--- /dev/null
+++ b/pkgs/by-name/ne/networkmanager-strongswan/package.nix
@@ -0,0 +1,63 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  intltool,
+  pkg-config,
+  networkmanager,
+  strongswanNM,
+  gtk3,
+  gtk4,
+  libsecret,
+  libnma,
+  libnma-gtk4,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "NetworkManager-strongswan";
+  version = "1.6.2";
+
+  src = fetchurl {
+    url = "https://download.strongswan.org/NetworkManager/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-jL8kf63MsCbTTvYn1M7YbpUOMXPl2h/ZY7Rpz2rAr34=";
+  };
+
+  nativeBuildInputs = [
+    intltool
+    pkg-config
+  ];
+
+  buildInputs = [
+    networkmanager
+    strongswanNM
+    libsecret
+    gtk3
+    gtk4
+    libnma
+    libnma-gtk4
+  ];
+
+  configureFlags = [
+    "--disable-more-warnings" # disables -Werror
+    "--with-charon=${strongswanNM}/libexec/ipsec/charon-nm"
+    "--with-nm-libexecdir=${placeholder "out"}/libexec"
+    "--with-nm-plugindir=${placeholder "out"}/lib/NetworkManager"
+    "--with-gtk4"
+  ];
+
+  PKG_CONFIG_LIBNM_VPNSERVICEDIR = "${placeholder "out"}/lib/NetworkManager/VPN";
+
+  passthru = {
+    networkManagerPlugin = "VPN/nm-strongswan-service.name";
+    networkManagerDbusDeps = [ strongswanNM ];
+    networkManagerTmpfilesRules = [
+      "d /etc/ipsec.d 0700 root root -"
+    ];
+  };
+
+  meta = with lib; {
+    description = "NetworkManager's strongswan plugin";
+    inherit (networkmanager.meta) platforms;
+    license = licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/by-name/ne/networkmanager_strongswan/package.nix b/pkgs/by-name/ne/networkmanager_strongswan/package.nix
deleted file mode 100644
index 5d0b6ae110e8..000000000000
--- a/pkgs/by-name/ne/networkmanager_strongswan/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  intltool,
-  pkg-config,
-  networkmanager,
-  strongswanNM,
-  gtk3,
-  gtk4,
-  libsecret,
-  libnma,
-  libnma-gtk4,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "NetworkManager-strongswan";
-  version = "1.6.2";
-
-  src = fetchurl {
-    url = "https://download.strongswan.org/NetworkManager/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-jL8kf63MsCbTTvYn1M7YbpUOMXPl2h/ZY7Rpz2rAr34=";
-  };
-
-  nativeBuildInputs = [
-    intltool
-    pkg-config
-  ];
-
-  buildInputs = [
-    networkmanager
-    strongswanNM
-    libsecret
-    gtk3
-    gtk4
-    libnma
-    libnma-gtk4
-  ];
-
-  configureFlags = [
-    "--disable-more-warnings" # disables -Werror
-    "--with-charon=${strongswanNM}/libexec/ipsec/charon-nm"
-    "--with-nm-libexecdir=${placeholder "out"}/libexec"
-    "--with-nm-plugindir=${placeholder "out"}/lib/NetworkManager"
-    "--with-gtk4"
-  ];
-
-  PKG_CONFIG_LIBNM_VPNSERVICEDIR = "${placeholder "out"}/lib/NetworkManager/VPN";
-
-  passthru = {
-    networkManagerPlugin = "VPN/nm-strongswan-service.name";
-    networkManagerDbusDeps = [ strongswanNM ];
-    networkManagerTmpfilesRules = [
-      "d /etc/ipsec.d 0700 root root -"
-    ];
-  };
-
-  meta = with lib; {
-    description = "NetworkManager's strongswan plugin";
-    inherit (networkmanager.meta) platforms;
-    license = licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d10327ff4865..8a0631807799 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1384,6 +1384,7 @@ mapAliases {
     or for all fonts
       fonts.packages = [ ... ] ++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts)
   ''; # Added 2024-11-09
+  networkmanager_strongswan = networkmanager-strongswan; # added 2025-06-29
   newlibCross = newlib; # Added 2024-09-06
   newlib-nanoCross = newlib-nano; # Added 2024-09-06
   nix-direnv-flakes = nix-direnv;
