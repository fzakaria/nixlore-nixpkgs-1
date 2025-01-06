From: "NeverBehave" <git@never.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wifiman: init at 1.2.8
Date: Mon, 06 Jan 2025 21:22:39 +0000
Message-ID: <371556.patch.a192eafc3794@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556/commits/a192eafc3794527ad0ec4fe4434ea7dc115fda28
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add gtk

wip

Sort secondary inputs

Update version to v1.1.3

Update meta with mainProgram and sourceProvenance

Simplify install phase

Stage temporary flake for development

Add desktop-file-utils and makeWrapper inputs
to at least start the program

Add debug tools to temp flake

Add module for wifiman service

Wrap the service binary
with PATH to wifi tool CLIs

Add wifi tools to temp flake

Remove old strace log

Lint and sort lines

Prune unused inputs

Remove unnecessary substituteInPlace
as Exec param is not fully qualified

Use lib to make bin lib paths
for better multiline package lists

add maintainer
---
 nixos/modules/services/networking/wifiman.nix | 47 ++++++++++++
 pkgs/by-name/wi/wifiman/package.nix           | 74 +++++++++++++++++++
 2 files changed, 121 insertions(+)
 create mode 100644 nixos/modules/services/networking/wifiman.nix
 create mode 100644 pkgs/by-name/wi/wifiman/package.nix

diff --git a/nixos/modules/services/networking/wifiman.nix b/nixos/modules/services/networking/wifiman.nix
new file mode 100644
index 000000000000..1a9e0b4e2d7f
--- /dev/null
+++ b/nixos/modules/services/networking/wifiman.nix
@@ -0,0 +1,47 @@
+{ config, lib, pkgs, ... }:
+
+let
+  wifimanPkg = pkgs.wifiman;
+  cfg = config.services.wifiman;
+in
+{
+  options.services.wifiman = {
+    enable = lib.mkEnableOption "WiFiman Desktop service";
+    package = lib.mkPackageOption pkgs "wifiman-desktop" { };
+    log_level = mkOption {
+      type = types.enum [
+        "debug"
+        "info"
+        "warning"
+        "error"
+        "critical"
+      ];
+      default = "info";
+      description = ''
+        Level of log messages to emit.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.wifiman-desktop = {
+      description = "WiFiman Desktop";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${wifimanPkg}/bin/wifiman-desktopd";
+        Restart = "always";
+        RestartSec = 30;
+        User = "root";
+        Environment = {
+          LOG_LEVEL = cfg.log_level;
+        };
+      };
+
+
+      preStart = ''
+        mkdir -m 777 -p /var/lib/wifiman/assets/devices/
+      '';
+    };
+  };
+}
diff --git a/pkgs/by-name/wi/wifiman/package.nix b/pkgs/by-name/wi/wifiman/package.nix
new file mode 100644
index 000000000000..3291be6d55df
--- /dev/null
+++ b/pkgs/by-name/wi/wifiman/package.nix
@@ -0,0 +1,74 @@
+{
+  autoPatchelfHook,
+  desktop-file-utils,
+  dpkg,
+  fetchurl,
+  iw,
+  net-tools,
+  lib,
+  libayatana-appindicator,
+  makeWrapper,
+  stdenv,
+  webkitgtk_4_1,
+  wirelesstools,
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.2.8";
+  pname = "wifiman";
+
+  src = fetchurl {
+    url = "https://desktop.wifiman.com/wifiman-desktop-${version}-amd64.deb";
+    hash = "sha256-R+MbwxfnBV9VcYWeM1NM08LX1Mz9+fy4r6uZILydlks=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeWrapper
+  ];
+
+  buildInputs = [
+    desktop-file-utils
+    iw
+    net-tools
+    libayatana-appindicator
+    webkitgtk_4_1
+    wirelesstools
+  ];
+
+  installPhase = ''
+    mv usr $out
+    # Wrap the service binary
+    makeWrapper $out/lib/wifiman-desktop/wifiman-desktopd $out/bin/wifiman-desktopd \
+      --prefix PATH : ${
+      lib.makeBinPath [
+        iw
+        net-tools
+        wirelesstools
+      ]
+    }
+    # Wrap the desktop binary
+    wrapProgram $out/bin/wifiman-desktop \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          desktop-file-utils
+        ]
+      } \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libayatana-appindicator
+        ]
+      }
+  '';
+
+  meta = with lib; {
+    description = "Desktop App for UniFi Device Discovery and Teleport VPN";
+    homepage = "https://wifiman.com";
+    license = licenses.unfree;
+    mainProgram = "wifiman-desktop";
+    maintainers = with maintainers; [ neverbehave ruffsl ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
