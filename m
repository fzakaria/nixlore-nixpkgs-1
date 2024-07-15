From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neard: remove
Date: Mon, 15 Jul 2024 07:23:35 +0000
Message-ID: <327287.patch.828bb4b1a1e0@nixpkgs.nixlore.dev>
In-Reply-To: <327287@nixpkgs.nixlore.dev>
References: <327287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327287/commits/828bb4b1a1e06ab5a313c1ca2a80da438f859799
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |  1 -
 nixos/modules/rename.nix                  |  1 +
 nixos/modules/services/desktops/neard.nix | 23 -------
 pkgs/servers/neard/default.nix            | 78 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 pkgs/top-level/all-packages.nix           |  2 -
 6 files changed, 2 insertions(+), 104 deletions(-)
 delete mode 100644 nixos/modules/services/desktops/neard.nix
 delete mode 100644 pkgs/servers/neard/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1e5787e44b55..3fd1c3a93b9a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -509,7 +509,6 @@
   ./services/desktops/gsignond.nix
   ./services/desktops/gvfs.nix
   ./services/desktops/malcontent.nix
-  ./services/desktops/neard.nix
   ./services/desktops/pipewire/pipewire.nix
   ./services/desktops/pipewire/wireplumber.nix
   ./services/desktops/profile-sync-daemon.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index a4c0f0d5c25e..00efcf5eff73 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -77,6 +77,7 @@ in
     (mkRemovedOptionModule [ "services" "mxisd" ] "The mxisd module has been removed as both mxisd and ma1sd got removed.")
     (mkRemovedOptionModule [ "services" "moinmoin" ] "The corresponding package was removed from nixpkgs.")
     (mkRemovedOptionModule [ "services" "mwlib" ] "The corresponding package was removed from nixpkgs.")
+    (mkRemovedOptionModule [ "services" "neard" ] "The corresponding package was removed from nixpkgs.")
     (mkRemovedOptionModule [ "services" "pantheon" "files" ] ''
       This module was removed, please add pkgs.pantheon.elementary-files to environment.systemPackages directly.
     '')
diff --git a/nixos/modules/services/desktops/neard.nix b/nixos/modules/services/desktops/neard.nix
deleted file mode 100644
index 5459d2e5a1e5..000000000000
--- a/nixos/modules/services/desktops/neard.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-# neard service.
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-{
-  ###### interface
-  options = {
-    services.neard = {
-      enable = mkEnableOption "neard, an NFC daemon";
-    };
-  };
-
-
-  ###### implementation
-  config = mkIf config.services.neard.enable {
-    environment.systemPackages = [ pkgs.neard ];
-
-    services.dbus.packages = [ pkgs.neard ];
-
-    systemd.packages = [ pkgs.neard ];
-  };
-}
diff --git a/pkgs/servers/neard/default.nix b/pkgs/servers/neard/default.nix
deleted file mode 100644
index 6518e8694f4c..000000000000
--- a/pkgs/servers/neard/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{ stdenv
-, lib
-, fetchurl
-, autoreconfHook
-, autoconf-archive
-, pkg-config
-, systemd
-, glib
-, dbus
-, libnl
-, python2Packages
-}:
-
-stdenv.mkDerivation rec {
-  pname = "neard";
-  version = "0.18";
-
-  outputs = [ "out" "dev" ];
-
-  src = fetchurl {
-    url = "https://git.kernel.org/pub/scm/network/nfc/neard.git/snapshot/neard-${version}.tar.gz";
-    sha256 = "wBPjEVMV4uEdFrXw8cjOmvvNuiaACq2RJF/ZtKXck4s=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    autoconf-archive
-    pkg-config
-    python2Packages.wrapPython
-  ];
-
-  buildInputs = [
-    systemd
-    glib
-    dbus
-    libnl
-  ] ++ (with python2Packages; [
-    python
-  ]);
-
-  pythonPath = with python2Packages; [
-    pygobject2
-    dbus-python
-    pygtk
-  ];
-
-  strictDeps = true;
-
-  enableParallelBuilding = true;
-
-  configureFlags = [
-    "--disable-debug"
-    "--enable-tools"
-    "--enable-ese"
-    "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
-  ];
-
-  postInstall = ''
-    install -m 0755 tools/snep-send $out/bin/
-
-    install -D -m644 src/main.conf $out/etc/neard/main.conf
-
-    # INFO: the config option "--enable-test" would copy the apps to $out/lib/neard/test/ instead
-    install -d $out/lib/neard
-    install -m 0755 test/* $out/lib/neard/
-    wrapPythonProgramsIn $out/lib/neard "$out $pythonPath"
-  '';
-
-  meta = with lib; {
-    description = "Near Field Communication manager";
-    homepage = "https://01.org/linux-nfc";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.unix;
-    # error: wcwidth-0.2.13 not supported for interpreter python2.7
-    broken = true; # Added 2024-03-17
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c531a2a06b4c..081f9e240129 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -928,6 +928,7 @@ mapAliases ({
   ### N ###
 
   ncdu_2 = ncdu; # Added 2022-07-22
+  neard = throw "neard has been removed as it is unmaintained"; # Added 2024-07-15
   nestopia = throw "nestopia was forked; use nestopia-ue instead"; # Added 2024-01-24
   net_snmp = throw "'net_snmp' has been renamed to/replaced by 'net-snmp'"; # Converted to throw 2023-09-10
   netbox_3_3 = throw "netbox 3.3 series has been removed as it was EOL"; # Added 2023-09-02
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 384d75d0214a..993af1675d71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25678,8 +25678,6 @@ with pkgs;
 
   nats-streaming-server = callPackage ../servers/nats-streaming-server { };
 
-  neard = callPackage ../servers/neard { };
-
   networkaudiod = callPackage ../servers/networkaudiod { };
 
   unifiedpush-common-proxies = callPackage ../servers/unifiedpush-common-proxies { };
