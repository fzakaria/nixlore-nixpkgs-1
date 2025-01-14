From: "Ota Mares" <1375307+omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/scrypted: init
Date: Tue, 14 Jan 2025 23:24:44 +0000
Message-ID: <373883.patch.9eaa3a21892d@nixpkgs.nixlore.dev>
In-Reply-To: <373883@nixpkgs.nixlore.dev>
References: <373883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373883/commits/9eaa3a21892d4966cda9166df6d596302213427d
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/scrypted.nix | 178 ++++++++++++++++++++++
 pkgs/by-name/sc/scrypted/package.nix      |  10 +-
 2 files changed, 182 insertions(+), 6 deletions(-)
 create mode 100644 nixos/modules/services/video/scrypted.nix

diff --git a/nixos/modules/services/video/scrypted.nix b/nixos/modules/services/video/scrypted.nix
new file mode 100644
index 000000000000..d4fd9efb72fa
--- /dev/null
+++ b/nixos/modules/services/video/scrypted.nix
@@ -0,0 +1,178 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.scrypted;
+
+  python312Packages =
+    python-pkgs: with python-pkgs; [
+      pip
+      setuptools
+      wheel
+      debugpy
+      gst-python
+    ];
+
+  python39Packages =
+    python-pkgs: with python-pkgs; [
+      pip
+      debugpy
+    ];
+
+  python312 = pkgs.python312.withPackages python312Packages;
+  python39 = pkgs.python39.withPackages python39Packages;
+
+  gstPlugins = with pkgs.gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-libav
+    gst-vaapi
+  ];
+in
+{
+  options.services.scrypted = {
+    enable = lib.mkEnableOption "Scrypted home automation server";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      description = "The scrypted package to use";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open ports 11080 and 10443 in the firewall";
+    };
+
+    installPath = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/scrypted";
+      description = "Directory where scrypted data will be stored";
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "scrypted";
+      description = "User account under which scrypted runs";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "scrypted";
+      description = "Group account under which scrypted runs";
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = "Environment file to load additional environment variables from";
+    };
+
+    extraEnvironment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      description = "Additional environment variables for scrypted";
+      example = lib.literalExpression ''
+        {
+          SCRYPTED_NVR_VOLUME = "/var/lib/scrypted/nvr";
+          SCRYPTED_SECURE_PORT = 443;
+          SCRYPTED_INSECURE_PORT = 8080;
+        }
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.scrypted = {
+      description = "Scrypted home automation server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = lib.mkMerge [
+        {
+          SCRYPTED_CAN_RESTART = "true";
+          SCRYPTED_INSTALL_PATH = cfg.installPath;
+          SCRYPTED_VOLUME = "${cfg.installPath}/volume";
+          SCRYPTED_PYTHON_PATH = "${lib.getExe python312}";
+          SCRYPTED_PYTHON39_PATH = "${lib.getExe python39}";
+          SCRYPTED_PYTHON312_PATH = "${lib.getExe python312}";
+          SCRYPTED_FFMPEG_PATH = "${lib.getExe pkgs.ffmpeg}";
+
+          LD_LIBRARY_PATH = lib.makeLibraryPath [
+            pkgs.gcc-unwrapped.lib
+            pkgs.tensorflow-lite
+          ];
+
+          GST_PLUGIN_PATH = lib.makeSearchPath "lib/gstreamer-1.0" gstPlugins;
+        }
+        cfg.extraEnvironment
+      ];
+
+      path = [
+        python39
+        python312
+        pkgs.ffmpeg
+        pkgs.gcc-unwrapped.lib
+        pkgs.gobject-introspection
+        pkgs.tensorflow-lite
+      ] ++ gstPlugins;
+
+      serviceConfig =
+        {
+          ExecStart = "${lib.getExe cfg.package}";
+          Restart = "always";
+          RestartSec = "3";
+
+          User = cfg.user;
+          Group = cfg.group;
+
+          StateDirectory = "scrypted";
+          StateDirectoryMode = "0750";
+
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          WorkingDirectory = cfg.installPath;
+          ReadWritePaths = [ cfg.installPath ];
+          PrivateDevices = false;
+          PrivateTmp = true;
+          NoNewPrivileges = true;
+          RestrictRealtime = true;
+
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+          ];
+
+        }
+        // lib.optionalAttrs (cfg.environmentFile != null) {
+          EnvironmentFile = cfg.environmentFile;
+        };
+    };
+
+    users.users = lib.mkIf (cfg.user == "scrypted") {
+      ${cfg.user} = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.installPath;
+        createHome = true;
+        description = "Scrypted service user";
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "scrypted") { ${cfg.group} = { }; };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [
+        11080
+        10443
+      ];
+    };
+  };
+}
diff --git a/pkgs/by-name/sc/scrypted/package.nix b/pkgs/by-name/sc/scrypted/package.nix
index a2d27c141f15..6d6c296b2d19 100644
--- a/pkgs/by-name/sc/scrypted/package.nix
+++ b/pkgs/by-name/sc/scrypted/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   nodejs_20,
   callPackage,
-  nix-update-script
+  nix-update-script,
 }:
 let
   npmHooks = callPackage ./hooks.nix { };
@@ -28,9 +28,7 @@ in
 
   sourceRoot = "${src.name}/server";
 
-  nativeBuildInputs = [
-    nodejs
-  ];
+  nativeBuildInputs = [ nodejs ];
 
   makeWrapperArgs = [ "--set NODE_ENV production" ];
 
@@ -44,12 +42,12 @@ in
 
   meta = {
     description = ''
-      Scrypted is a high performance home video integration platform and NVR with smart detections.
+      Scrypted is a high performance home video integration platform and NVR with smart detections
     '';
     mainProgram = "scrypted-serve";
     homepage = "https://github.com/koush/scrypted";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.all;
     # maintainers = lib.maintainers [ ];
   };
 }
