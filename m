From: "PastMoments" <3858420+PastMoments@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add Hyper-V Enhanced Guest support option
Date: Sun, 31 Mar 2024 05:44:03 +0000
Message-ID: <300418.patch.213121951d85@nixpkgs.nixlore.dev>
In-Reply-To: <300418@nixpkgs.nixlore.dev>
References: <300418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300418/commits/213121951d85adea10c9822009da0b7ef0384cca
X-GitHub-Login: PastMoments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xrdp.nix    | 35 +++++++-
 nixos/modules/virtualisation/hyperv-guest.nix | 88 +++++++++++++------
 2 files changed, 92 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index 7e6634cd239a..de9e6e7a2a3a 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -40,8 +40,12 @@ let
 
     ${cfg.extraConfDirCommands}
   '';
-in
-{
+
+  portFlag = if cfg.transportMode == null then
+    "${toString cfg.port}"
+  else
+    "${cfg.transportMode}://${cfg.address}:${toString cfg.port}";
+in {
 
   ###### interface
 
@@ -58,6 +62,25 @@ in
         package = mkPackageOptionMD pkgs "pulseaudio-module-xrdp" {};
       };
 
+      transportMode = mkOption {
+        type = types.enum [ null "unix" "tcp" "tcp6" "vsock" ];
+        default = null;
+        example = "tcp6";
+        description = lib.mdDoc ''
+          Specifies the transport mode on which the xrdp daemon listens. Null means all interfaces.
+        '';
+      };
+
+      address = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = "192.168.1.1";
+        description = lib.mdDoc ''
+          Specifies the addresses on which the xrdp daemon listens. Null means all addresses.
+          Will be cid for vsock mode.
+        '';
+      };
+
       port = mkOption {
         type = types.port;
         default = 3389;
@@ -139,6 +162,12 @@ in
     })
 
     (mkIf cfg.enable {
+      assertions = [{
+        assertion = cfg.transportMode == null -> cfg.address == null;
+        message = ''
+          address can't be set without transportMode
+        '';
+      }];
 
       networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
 
@@ -186,7 +215,7 @@ in
             User = "xrdp";
             Group = "xrdp";
             PermissionsStartOnly = true;
-            ExecStart = "${pkgs.xrdp}/bin/xrdp --nodaemon --port ${toString cfg.port} --config ${confDir}/xrdp.ini";
+            ExecStart = "${pkgs.xrdp}/bin/xrdp --nodaemon --port ${portFlag} --config ${confDir}/xrdp.ini";
           };
         };
 
diff --git a/nixos/modules/virtualisation/hyperv-guest.nix b/nixos/modules/virtualisation/hyperv-guest.nix
index cba4f92abe82..604c825c1960 100644
--- a/nixos/modules/virtualisation/hyperv-guest.nix
+++ b/nixos/modules/virtualisation/hyperv-guest.nix
@@ -10,6 +10,9 @@ in {
     virtualisation.hypervGuest = {
       enable = mkEnableOption (lib.mdDoc "Hyper-V Guest Support");
 
+      enhancedSession =
+        mkEnableOption (lib.mdDoc "Hyper-V Enhanced Session Support");
+
       videoMode = mkOption {
         type = types.str;
         default = "1152x864";
@@ -25,40 +28,69 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
-    boot = {
-      initrd.kernelModules = [
-        "hv_balloon" "hv_netvsc" "hv_storvsc" "hv_utils" "hv_vmbus"
-      ];
+  config = mkIf cfg.enable (mkMerge [
+    {
+      boot = {
+        initrd.kernelModules = [
+          "hv_balloon" "hv_netvsc" "hv_storvsc" "hv_utils" "hv_vmbus"
+        ];
 
-      initrd.availableKernelModules = [ "hyperv_keyboard" ];
+        initrd.availableKernelModules = [ "hyperv_keyboard" ];
 
-      kernelParams = [
-        "video=hyperv_fb:${cfg.videoMode}" "elevator=noop"
-      ];
-    };
+        kernelParams = [
+          "video=hyperv_fb:${cfg.videoMode}" "elevator=noop"
+        ];
+        blacklistedKernelModules = [ "hyperv_fb" ]; # workaround to use hyperv_drm
+      };
 
-    environment.systemPackages = [ config.boot.kernelPackages.hyperv-daemons.bin ];
+      environment.systemPackages = [ config.boot.kernelPackages.hyperv-daemons.bin ];
 
-    # enable hotadding cpu/memory
-    services.udev.packages = lib.singleton (pkgs.writeTextFile {
-      name = "hyperv-cpu-and-memory-hotadd-udev-rules";
-      destination = "/etc/udev/rules.d/99-hyperv-cpu-and-memory-hotadd.rules";
-      text = ''
-        # Memory hotadd
-        SUBSYSTEM=="memory", ACTION=="add", DEVPATH=="/devices/system/memory/memory[0-9]*", TEST=="state", ATTR{state}="online"
+      # enable hotadding cpu/memory
+      services.udev.packages = lib.singleton (pkgs.writeTextFile {
+        name = "hyperv-cpu-and-memory-hotadd-udev-rules";
+        destination = "/etc/udev/rules.d/99-hyperv-cpu-and-memory-hotadd.rules";
+        text = ''
+          # Memory hotadd
+          SUBSYSTEM=="memory", ACTION=="add", DEVPATH=="/devices/system/memory/memory[0-9]*", TEST=="state", ATTR{state}="online"
 
-        # CPU hotadd
-        SUBSYSTEM=="cpu", ACTION=="add", DEVPATH=="/devices/system/cpu/cpu[0-9]*", TEST=="online", ATTR{online}="1"
-      '';
-    });
+          # CPU hotadd
+          SUBSYSTEM=="cpu", ACTION=="add", DEVPATH=="/devices/system/cpu/cpu[0-9]*", TEST=="online", ATTR{online}="1"
+        '';
+      });
 
-    systemd = {
-      packages = [ config.boot.kernelPackages.hyperv-daemons.lib ];
+      systemd = {
+        packages = [ config.boot.kernelPackages.hyperv-daemons.lib ];
 
-      targets.hyperv-daemons = {
-        wantedBy = [ "multi-user.target" ];
+        targets.hyperv-daemons = {
+          wantedBy = [ "multi-user.target" ];
+        };
       };
-    };
-  };
+    }
+    (mkIf cfg.enable {
+      assertions = [{
+        assertion = config.hardware.pulseaudio.enable;
+        message = ''
+          Audio support for Hyper-V (xrdp) currently only supports pulseaudio
+        '';
+      }];
+      services.xrdp = {
+        enable = true;
+        openFirewall = true;
+        transportMode = "vsock";
+        address = "-1";
+        audio.enable = true;
+        extraConfDirCommands = ''
+          substituteInPlace $out/xrdp.ini \
+            --replace-fail security_layer=negotiate security_layer=rdp \
+            --replace-fail crypt_level=high crypt_level=none \
+            --replace-fail bitmap_compression=true bitmap_compression=false
+
+          substituteInPlace $out/sesman.ini \
+            --replace-fail FuseMountName=thinclient_drives FuseMountName=shared-drives
+        '';
+      };
+      boot.kernelModules = [ "hv_sock" ];
+
+    })
+  ]);
 }
