From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libvirtd: add options to configure modular libvirt daemons
Date: Sat, 16 Nov 2024 18:08:13 +0000
Message-ID: <356532.patch.5ff8adcc55c8@nixpkgs.nixlore.dev>
In-Reply-To: <356532@nixpkgs.nixlore.dev>
References: <356532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356532/commits/5ff8adcc55c8282f2593510c7dc32339e461e93a
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix | 553 ++++++++++++++--------
 1 file changed, 356 insertions(+), 197 deletions(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 35f5c4070b5a..fdbc6e887c9a 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -6,11 +6,6 @@ let
 
   cfg = config.virtualisation.libvirtd;
   vswitch = config.virtualisation.vswitch;
-  configFile = pkgs.writeText "libvirtd.conf" ''
-    auth_unix_ro = "polkit"
-    auth_unix_rw = "polkit"
-    ${cfg.extraConfig}
-  '';
   qemuConfigFile = pkgs.writeText "qemu.conf" ''
     ${optionalString cfg.qemu.ovmf.enable ''
       nvram = [ "/run/libvirt/nix-ovmf/AAVMF_CODE.fd:/run/libvirt/nix-ovmf/AAVMF_VARS.fd", "/run/libvirt/nix-ovmf/OVMF_CODE.fd:/run/libvirt/nix-ovmf/OVMF_VARS.fd" ]
@@ -24,6 +19,43 @@ let
   dirName = "libvirt";
   subDirs = list: [ dirName ] ++ map (e: "${dirName}/${e}") list;
 
+  virtServiceConf = name: {
+    wantedBy = [ "multi-user.target" ];
+    requires = [ "libvirtd-config.service" ];
+    after = [ "libvirtd-config.service" ] ++ optional vswitch.enable "ovs-vswitchd.service";
+
+    environment."${toUpper name}_ARGS" = escapeShellArgs (
+      [
+        "--config"
+        (
+          let
+            capitalizeStr = str: "${toUpper (builtins.substring 0 1 str)}${builtins.substring 1 (builtins.stringLength str) str}";
+          in
+          pkgs.writeText "${name}.conf" ''
+            auth_unix_ro = "polkit"
+            auth_unix_rw = "polkit"
+            ${if (name != "libvirtd") then cfg."extra${capitalizeStr name}Config" else cfg.extraConfig}
+          ''
+        )
+        "--timeout"
+        "120" # from ${libvirt}/var/lib/sysconfig/libvirtd
+      ]
+      ++ cfg.extraOptions
+    );
+
+    path = [ cfg.qemu.package pkgs.netcat ] # libvirtd requires qemu-img to manage disk images
+      ++ optional vswitch.enable vswitch.package
+      ++ optional cfg.qemu.swtpm.enable cfg.qemu.swtpm.package;
+
+    serviceConfig = {
+      Type = "notify";
+      KillMode = "process"; # when stopping, leave the VMs alone
+      Restart = "no";
+      OOMScoreAdjust = "-999";
+    };
+    restartIfChanged = false;
+  };
+
   ovmfModule = types.submodule {
     options = {
       enable = mkOption {
@@ -247,6 +279,31 @@ in
       '';
     };
 
+    modularDaemons = mkOption {
+      type =
+        with types;
+        listOf (enum [
+          "virtchd"
+          "virtinterfaced"
+          "virtlxcd"
+          "virtnetworkd"
+          "virtnodedevd"
+          "virtnwfilterd"
+          "virtproxyd"
+          "virtqemud"
+          "virtsecretd"
+          "virtstoraged"
+          "virtvboxd"
+          "virtvzd"
+          "virtxend"
+        ]);
+      default = [ ];
+      description = ''
+        List of modular Libvirt daemons to be enabled instead of the
+        monolith daemon libvirtd.
+      '';
+    };
+
     package = mkPackageOption pkgs "libvirt" { };
 
     extraConfig = mkOption {
@@ -258,6 +315,123 @@ in
       '';
     };
 
+    extraVirtchdConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the virtchd configuration file,
+        virtchd.conf.
+      '';
+    };
+
+    extraVirtinterfacedConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the virtinterfaced configuration file,
+        virtinterfaced.conf.
+      '';
+    };
+
+    extraVirtlxcdConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the virtlxcd configuration file,
+        virtlxcd.conf.
+      '';
+    };
+
+    extraVirtnetworkdConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the virtnetworkd configuration file,
+        virtnetworkd.conf.
+      '';
+    };
+
+    extraVirtnodedevdConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the virtnodedevd configuration file,
+        virtnodedevd.conf.
+      '';
+    };
+
+    extraVirtnwfilterdConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the virtnwfilterd configuration file,
+        virtnwfilterd.conf.
+      '';
+    };
+
+    extraVirtproxydConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the virtproxyd configuration file,
+        virtproxyd.conf.
+      '';
+    };
+
+    extraVirtqemudConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the virtqemud configuration file,
+        virtqemud.conf.
+      '';
+    };
+
+    extraVirtsecretdConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the virtsecretd configuration file,
+        virtsecretd.conf.
+      '';
+    };
+
+    extraVirtstoragedConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the virtstoraged configuration file,
+        virtstoraged.conf.
+      '';
+    };
+
+    extraVirtvboxdConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the virtvboxd configuration file,
+        virtvboxd.conf.
+      '';
+    };
+
+    extraVirtvzdConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the virtvzd configuration file,
+        virtvzd.conf.
+      '';
+    };
+
+    extraVirtxendConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra contents appended to the virtxend configuration file,
+        virtxend.conf.
+      '';
+    };
+
     extraOptions = mkOption {
       type = types.listOf types.str;
       default = [ ];
@@ -366,212 +540,197 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = mkIf cfg.enable (mkMerge [
+    {
+      assertions = [
+        {
+          assertion = config.virtualisation.libvirtd.qemu.ovmf.package == null;
+          message = ''
+            The option virtualisation.libvirtd.qemu.ovmf.package is superseded by virtualisation.libvirtd.qemu.ovmf.packages.
+            If this option was set to `foo`, set the option `virtualisation.libvirtd.qemu.ovmf.packages' to `[foo.fd]` instead.
+          '';
+        }
+        {
+          assertion = config.security.polkit.enable;
+          message = "The libvirtd module currently requires Polkit to be enabled ('security.polkit.enable = true').";
+        }
+      ];
+
+      environment = {
+        # this file is expected in /etc/qemu and not sysconfdir (/var/lib)
+        etc."qemu/bridge.conf".text = lib.concatMapStringsSep "\n"
+          (e:
+            "allow ${e}")
+          cfg.allowedBridges;
+        systemPackages = with pkgs; [ libressl.nc iptables cfg.package cfg.qemu.package ];
+        etc.ethertypes.source = "${pkgs.iptables}/etc/ethertypes";
+      };
 
-    assertions = [
-      {
-        assertion = config.virtualisation.libvirtd.qemu.ovmf.package == null;
-        message = ''
-        The option virtualisation.libvirtd.qemu.ovmf.package is superseded by virtualisation.libvirtd.qemu.ovmf.packages.
-        If this option was set to `foo`, set the option `virtualisation.libvirtd.qemu.ovmf.packages' to `[foo.fd]` instead.
-        '';
-      }
-      {
-        assertion = config.security.polkit.enable;
-        message = "The libvirtd module currently requires Polkit to be enabled ('security.polkit.enable = true').";
-      }
-    ];
-
-    environment = {
-      # this file is expected in /etc/qemu and not sysconfdir (/var/lib)
-      etc."qemu/bridge.conf".text = lib.concatMapStringsSep "\n"
-        (e:
-          "allow ${e}")
-        cfg.allowedBridges;
-      systemPackages = with pkgs; [ libressl.nc iptables cfg.package cfg.qemu.package ];
-      etc.ethertypes.source = "${pkgs.iptables}/etc/ethertypes";
-    };
-
-    boot.kernelModules = [ "tun" ];
-
-    users.groups.libvirtd.gid = config.ids.gids.libvirtd;
-
-    # libvirtd runs qemu as this user and group by default
-    users.extraGroups.qemu-libvirtd.gid = config.ids.gids.qemu-libvirtd;
-    users.extraUsers.qemu-libvirtd = {
-      uid = config.ids.uids.qemu-libvirtd;
-      isNormalUser = false;
-      group = "qemu-libvirtd";
-    };
-
-    security.wrappers.qemu-bridge-helper = {
-      setuid = true;
-      owner = "root";
-      group = "root";
-      source = "${cfg.qemu.package}/libexec/qemu-bridge-helper";
-    };
-
-    programs.ssh.extraConfig = mkIf cfg.sshProxy ''
-      Include ${cfg.package}/etc/ssh/ssh_config.d/30-libvirt-ssh-proxy.conf
-    '';
-
-    systemd.packages = [ cfg.package ];
-
-    systemd.services.libvirtd-config = {
-      description = "Libvirt Virtual Machine Management Daemon - configuration";
-      script = ''
-        # Copy default libvirt network config .xml files to /var/lib
-        # Files modified by the user will not be overwritten
-        for i in $(cd ${cfg.package}/var/lib && echo \
-            libvirt/qemu/networks/*.xml \
-            libvirt/nwfilter/*.xml );
-        do
-            # Intended behavior
-            # shellcheck disable=SC2174
-            mkdir -p "/var/lib/$(dirname "$i")" -m 755
-            if [ ! -e "/var/lib/$i" ]; then
-              cp -pd "${cfg.package}/var/lib/$i" "/var/lib/$i"
-            fi
-        done
-
-        # Copy generated qemu config to libvirt directory
-        cp -f ${qemuConfigFile} /var/lib/${dirName}/qemu.conf
-
-        # stable (not GC'able as in /nix/store) paths for using in <emulator> section of xml configs
-        for emulator in ${cfg.package}/libexec/libvirt_lxc ${cfg.qemu.package}/bin/qemu-kvm ${cfg.qemu.package}/bin/qemu-system-*; do
-          ln -s --force "$emulator" /run/${dirName}/nix-emulators/
-        done
-
-        ln -s --force ${cfg.qemu.package}/bin/qemu-pr-helper /run/${dirName}/nix-helpers/
-
-        ${optionalString cfg.qemu.ovmf.enable (let
-          ovmfpackage = pkgs.buildEnv {
-            name = "qemu-ovmf";
-            paths = cfg.qemu.ovmf.packages;
-          };
-        in
-          ''
-          ln -s --force ${ovmfpackage}/FV/AAVMF_CODE.fd /run/${dirName}/nix-ovmf/
-          ln -s --force ${ovmfpackage}/FV/OVMF_CODE.fd /run/${dirName}/nix-ovmf/
-          ln -s --force ${ovmfpackage}/FV/AAVMF_VARS.fd /run/${dirName}/nix-ovmf/
-          ln -s --force ${ovmfpackage}/FV/OVMF_VARS.fd /run/${dirName}/nix-ovmf/
-        '')}
-
-        # Symlink hooks to /var/lib/libvirt
-        ${concatStringsSep "\n" (map (driver:
-          ''
-          mkdir -p /var/lib/${dirName}/hooks/${driver}.d
-          rm -rf /var/lib/${dirName}/hooks/${driver}.d/*
-          ${concatStringsSep "\n" (mapAttrsToList (name: value:
-            "ln -s --force ${value} /var/lib/${dirName}/hooks/${driver}.d/${name}") cfg.hooks.${driver})}
-        '') (attrNames cfg.hooks))}
-      '';
+      boot.kernelModules = [ "tun" ];
+
+      users.groups.libvirtd.gid = config.ids.gids.libvirtd;
 
-      serviceConfig = {
-        Type = "oneshot";
-        RuntimeDirectoryPreserve = "yes";
-        LogsDirectory = subDirs [ "qemu" ];
-        RuntimeDirectory = subDirs [ "nix-emulators" "nix-helpers" "nix-ovmf" ];
-        StateDirectory = subDirs [ "dnsmasq" ];
+      # libvirtd runs qemu as this user and group by default
+      users.extraGroups.qemu-libvirtd.gid = config.ids.gids.qemu-libvirtd;
+      users.extraUsers.qemu-libvirtd = {
+        uid = config.ids.uids.qemu-libvirtd;
+        isNormalUser = false;
+        group = "qemu-libvirtd";
       };
-    };
 
-    systemd.services.libvirtd = {
-      wantedBy = [ "multi-user.target" ];
-      requires = [ "libvirtd-config.service" ];
-      after = [ "libvirtd-config.service" ]
-        ++ optional vswitch.enable "ovs-vswitchd.service";
-
-      environment.LIBVIRTD_ARGS = escapeShellArgs (
-        [
-          "--config"
-          configFile
-          "--timeout"
-          "120" # from ${libvirt}/var/lib/sysconfig/libvirtd
-        ] ++ cfg.extraOptions
-      );
-
-      path = [ cfg.qemu.package pkgs.netcat ] # libvirtd requires qemu-img to manage disk images
-        ++ optional vswitch.enable vswitch.package
-        ++ optional cfg.qemu.swtpm.enable cfg.qemu.swtpm.package;
-
-      serviceConfig = {
-        Type = "notify";
-        KillMode = "process"; # when stopping, leave the VMs alone
-        Restart = "no";
-        OOMScoreAdjust = "-999";
+      security.wrappers.qemu-bridge-helper = {
+        setuid = true;
+        owner = "root";
+        group = "root";
+        source = "${cfg.qemu.package}/libexec/qemu-bridge-helper";
       };
-      restartIfChanged = false;
-    };
 
-    systemd.services.virtchd = {
-      path = [ pkgs.cloud-hypervisor ];
-    };
+      programs.ssh.extraConfig = mkIf cfg.sshProxy ''
+        Include ${cfg.package}/etc/ssh/ssh_config.d/30-libvirt-ssh-proxy.conf
+      '';
 
-    systemd.services.libvirt-guests = {
-      wantedBy = [ "multi-user.target" ];
-      path = with pkgs; [ coreutils gawk cfg.package ];
-      restartIfChanged = false;
+      systemd.packages = [ cfg.package ];
+
+      systemd.services.libvirtd-config = {
+        description = "Libvirt Virtual Machine Management Daemon - configuration";
+        script = ''
+          # Copy default libvirt network config .xml files to /var/lib
+          # Files modified by the user will not be overwritten
+          for i in $(cd ${cfg.package}/var/lib && echo \
+              libvirt/qemu/networks/*.xml \
+              libvirt/nwfilter/*.xml );
+          do
+              # Intended behavior
+              # shellcheck disable=SC2174
+              mkdir -p "/var/lib/$(dirname "$i")" -m 755
+              if [ ! -e "/var/lib/$i" ]; then
+                cp -pd "${cfg.package}/var/lib/$i" "/var/lib/$i"
+              fi
+          done
+
+          # Copy generated qemu config to libvirt directory
+          cp -f ${qemuConfigFile} /var/lib/${dirName}/qemu.conf
+
+          # stable (not GC'able as in /nix/store) paths for using in <emulator> section of xml configs
+          for emulator in ${cfg.package}/libexec/libvirt_lxc ${cfg.qemu.package}/bin/qemu-kvm ${cfg.qemu.package}/bin/qemu-system-*; do
+            ln -s --force "$emulator" /run/${dirName}/nix-emulators/
+          done
+
+          ln -s --force ${cfg.qemu.package}/bin/qemu-pr-helper /run/${dirName}/nix-helpers/
+
+          ${optionalString cfg.qemu.ovmf.enable (let
+            ovmfpackage = pkgs.buildEnv {
+              name = "qemu-ovmf";
+              paths = cfg.qemu.ovmf.packages;
+            };
+          in
+            ''
+            ln -s --force ${ovmfpackage}/FV/AAVMF_CODE.fd /run/${dirName}/nix-ovmf/
+            ln -s --force ${ovmfpackage}/FV/OVMF_CODE.fd /run/${dirName}/nix-ovmf/
+            ln -s --force ${ovmfpackage}/FV/AAVMF_VARS.fd /run/${dirName}/nix-ovmf/
+            ln -s --force ${ovmfpackage}/FV/OVMF_VARS.fd /run/${dirName}/nix-ovmf/
+          '')}
+
+          # Symlink hooks to /var/lib/libvirt
+          ${concatStringsSep "\n" (map (driver:
+            ''
+            mkdir -p /var/lib/${dirName}/hooks/${driver}.d
+            rm -rf /var/lib/${dirName}/hooks/${driver}.d/*
+            ${concatStringsSep "\n" (mapAttrsToList (name: value:
+              "ln -s --force ${value} /var/lib/${dirName}/hooks/${driver}.d/${name}") cfg.hooks.${driver})}
+          '') (attrNames cfg.hooks))}
+        '';
 
-      environment.ON_BOOT = "${cfg.onBoot}";
-      environment.ON_SHUTDOWN = "${cfg.onShutdown}";
-      environment.PARALLEL_SHUTDOWN = "${toString cfg.parallelShutdown}";
-      environment.SHUTDOWN_TIMEOUT = "${toString cfg.shutdownTimeout}";
-      environment.START_DELAY = "${toString cfg.startDelay}";
-    };
+        serviceConfig = {
+          Type = "oneshot";
+          RuntimeDirectoryPreserve = "yes";
+          LogsDirectory = subDirs [ "qemu" ];
+          RuntimeDirectory = subDirs [ "nix-emulators" "nix-helpers" "nix-ovmf" ];
+          StateDirectory = subDirs [ "dnsmasq" ];
+        };
+      };
 
-    systemd.sockets.virtlogd = {
-      description = "Virtual machine log manager socket";
-      wantedBy = [ "sockets.target" ];
-      listenStreams = [ "/run/${dirName}/virtlogd-sock" ];
-    };
+      systemd.services.virtchd = {
+        path = [ pkgs.cloud-hypervisor ];
+      };
 
-    systemd.services.virtlogd = {
-      description = "Virtual machine log manager";
-      serviceConfig.ExecStart = "@${cfg.package}/sbin/virtlogd virtlogd";
-      restartIfChanged = false;
-    };
+      systemd.services.libvirt-guests = {
+        wantedBy = [ "multi-user.target" ];
+        path = with pkgs; [ coreutils gawk cfg.package ];
+        restartIfChanged = false;
 
-    systemd.sockets.virtlockd = {
-      description = "Virtual machine lock manager socket";
-      wantedBy = [ "sockets.target" ];
-      listenStreams = [ "/run/${dirName}/virtlockd-sock" ];
-    };
+        environment.ON_BOOT = "${cfg.onBoot}";
+        environment.ON_SHUTDOWN = "${cfg.onShutdown}";
+        environment.PARALLEL_SHUTDOWN = "${toString cfg.parallelShutdown}";
+        environment.SHUTDOWN_TIMEOUT = "${toString cfg.shutdownTimeout}";
+        environment.START_DELAY = "${toString cfg.startDelay}";
+      };
 
-    systemd.services.virtlockd = {
-      description = "Virtual machine lock manager";
-      serviceConfig.ExecStart = "@${cfg.package}/sbin/virtlockd virtlockd";
-      restartIfChanged = false;
-    };
+      systemd.sockets.virtlogd = {
+        description = "Virtual machine log manager socket";
+        wantedBy = [ "sockets.target" ];
+        listenStreams = [ "/run/${dirName}/virtlogd-sock" ];
+      };
 
-    # https://libvirt.org/daemons.html#monolithic-systemd-integration
-    systemd.sockets.libvirtd.wantedBy = [ "sockets.target" ];
+      systemd.services.virtlogd = {
+        description = "Virtual machine log manager";
+        serviceConfig.ExecStart = "@${cfg.package}/sbin/virtlogd virtlogd";
+        restartIfChanged = false;
+      };
 
-    systemd.tmpfiles.rules = let
-      vhostUserCollection = pkgs.buildEnv {
-        name = "vhost-user";
-        paths = cfg.qemu.vhostUserPackages;
-        pathsToLink = [ "/share/qemu/vhost-user" ];
+      systemd.sockets.virtlockd = {
+        description = "Virtual machine lock manager socket";
+        wantedBy = [ "sockets.target" ];
+        listenStreams = [ "/run/${dirName}/virtlockd-sock" ];
       };
-    in [ "L+ /var/lib/qemu/vhost-user - - - - ${vhostUserCollection}/share/qemu/vhost-user" ];
-
-    security.polkit = {
-      enable = true;
-      extraConfig = ''
-        polkit.addRule(function(action, subject) {
-          if (action.id == "org.libvirt.unix.manage" &&
-            subject.isInGroup("libvirtd")) {
-            return polkit.Result.YES;
-          }
-        });
-      '';
-    };
 
-    system.nssModules = optional (cfg.nss.enable or cfg.nss.enableGuest) cfg.package;
-    system.nssDatabases.hosts = mkMerge [
-      # ensure that the NSS modules come between mymachines (which is 400) and resolve (which is 501)
-      (mkIf cfg.nss.enable (mkOrder 430 [ "libvirt" ]))
-      (mkIf cfg.nss.enableGuest (mkOrder 432 [ "libvirt_guest" ]))
-    ];
-  };
+      systemd.services.virtlockd = {
+        description = "Virtual machine lock manager";
+        serviceConfig.ExecStart = "@${cfg.package}/sbin/virtlockd virtlockd";
+        restartIfChanged = false;
+      };
+
+      systemd.tmpfiles.rules = let
+        vhostUserCollection = pkgs.buildEnv {
+          name = "vhost-user";
+          paths = cfg.qemu.vhostUserPackages;
+          pathsToLink = [ "/share/qemu/vhost-user" ];
+        };
+      in [ "L+ /var/lib/qemu/vhost-user - - - - ${vhostUserCollection}/share/qemu/vhost-user" ];
+
+      security.polkit = {
+        enable = true;
+        extraConfig = ''
+          polkit.addRule(function(action, subject) {
+            if (action.id == "org.libvirt.unix.manage" &&
+              subject.isInGroup("libvirtd")) {
+              return polkit.Result.YES;
+            }
+          });
+        '';
+      };
+
+      system.nssModules = optional (cfg.nss.enable or cfg.nss.enableGuest) cfg.package;
+      system.nssDatabases.hosts = mkMerge [
+        # ensure that the NSS modules come between mymachines (which is 400) and resolve (which is 501)
+        (mkIf cfg.nss.enable (mkOrder 430 [ "libvirt" ]))
+        (mkIf cfg.nss.enableGuest (mkOrder 432 [ "libvirt_guest" ]))
+      ];
+    }
+
+    (mkIf (cfg.modularDaemons == [ ]) {
+      systemd.services.libvirtd = virtServiceConf "libvirtd";
+
+      # https://libvirt.org/daemons.html#monolithic-systemd-integration
+      systemd.sockets.libvirtd.wantedBy = [ "sockets.target" ];
+    })
+
+    (mkIf (cfg.modularDaemons != [ ]) {
+      systemd.services = genAttrs cfg.modularDaemons (item: virtServiceConf item);
+
+      systemd.sockets = genAttrs cfg.modularDaemons (item: {
+        wantedBy = [ "sockets.target" ];
+      });
+    })
+  ]);
 }
