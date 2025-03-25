From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: switch to socket based daemons
Date: Tue, 25 Mar 2025 11:09:48 +0000
Message-ID: <393051.patch.292ec793e1bb@nixpkgs.nixlore.dev>
In-Reply-To: <393051@nixpkgs.nixlore.dev>
References: <393051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393051/commits/292ec793e1bb322648ca474fea5e3d1eae15a21e
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/libvirtd.nix     | 278 +++++++++---------
 .../development/libraries/libvirt/default.nix |   7 +-
 2 files changed, 141 insertions(+), 144 deletions(-)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 2fe7406c8362..5b28a9a62b4d 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -442,155 +442,151 @@ in
 
     systemd.packages = [ cfg.package ];
 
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
-        ${optionalString cfg.qemu.ovmf.enable (
-          let
-            ovmfpackage = pkgs.buildEnv {
-              name = "qemu-ovmf";
-              paths = cfg.qemu.ovmf.packages;
+    systemd.services = lib.mkMerge [
+      (
+        let
+          daemons = [
+            "virtqemud"
+            "virtinterfacesd"
+            "virtnetworkd"
+            "virtnodedevd"
+            "virtfilterd"
+            "virtsecretd"
+            "virtstoraged"
+          ];
+        in
+        builtins.listToAttrs (
+          map (daemon: {
+            name = daemon;
+            value = {
+              requires = [ "libvirtd-config.service" ];
+              after = [ "libvirtd-config.service" ];
+              path =
+                [
+                  cfg.qemu.package
+                  pkgs.netcat
+                ]
+                ++ optional vswitch.enable vswitch.package
+                ++ optional cfg.qemu.swtpm.enable cfg.qemu.swtpm.package;
             };
-          in
-          ''
-            ln -s --force ${ovmfpackage}/FV/AAVMF_CODE{,.ms}.fd /run/${dirName}/nix-ovmf/
-            ln -s --force ${ovmfpackage}/FV/OVMF_CODE{,.ms}.fd /run/${dirName}/nix-ovmf/
-            ln -s --force ${ovmfpackage}/FV/AAVMF_VARS{,.ms}.fd /run/${dirName}/nix-ovmf/
-            ln -s --force ${ovmfpackage}/FV/OVMF_VARS{,.ms}.fd /run/${dirName}/nix-ovmf/
-          ''
-        )}
-
-        # Symlink hooks to /var/lib/libvirt
-        ${concatStringsSep "\n" (
-          map (driver: ''
-            mkdir -p /var/lib/${dirName}/hooks/${driver}.d
-            rm -rf /var/lib/${dirName}/hooks/${driver}.d/*
+          }) daemons
+        )
+      )
+      {
+        libvirtd-config = {
+          description = "Libvirt Virtual Machine Management Daemon - configuration";
+          script = ''
+            # Copy default libvirt network config .xml files to /var/lib
+            # Files modified by the user will not be overwritten
+            for i in $(cd ${cfg.package}/var/lib && echo \
+                libvirt/qemu/networks/*.xml \
+                libvirt/nwfilter/*.xml );
+            do
+                # Intended behavior
+                # shellcheck disable=SC2174
+                mkdir -p "/var/lib/$(dirname "$i")" -m 755
+                if [ ! -e "/var/lib/$i" ]; then
+                  cp -pd "${cfg.package}/var/lib/$i" "/var/lib/$i"
+                fi
+            done
+
+            # Copy generated qemu config to libvirt directory
+            cp -f ${qemuConfigFile} /var/lib/${dirName}/qemu.conf
+
+            # stable (not GC'able as in /nix/store) paths for using in <emulator> section of xml configs
+            for emulator in ${cfg.package}/libexec/libvirt_lxc ${cfg.qemu.package}/bin/qemu-kvm ${cfg.qemu.package}/bin/qemu-system-*; do
+              ln -s --force "$emulator" /run/${dirName}/nix-emulators/
+            done
+
+            ln -s --force ${cfg.qemu.package}/bin/qemu-pr-helper /run/${dirName}/nix-helpers/
+
+            ${optionalString cfg.qemu.ovmf.enable (
+              let
+                ovmfpackage = pkgs.buildEnv {
+                  name = "qemu-ovmf";
+                  paths = cfg.qemu.ovmf.packages;
+                };
+              in
+              ''
+                ln -s --force ${ovmfpackage}/FV/AAVMF_CODE{,.ms}.fd /run/${dirName}/nix-ovmf/
+                ln -s --force ${ovmfpackage}/FV/OVMF_CODE{,.ms}.fd /run/${dirName}/nix-ovmf/
+                ln -s --force ${ovmfpackage}/FV/AAVMF_VARS{,.ms}.fd /run/${dirName}/nix-ovmf/
+                ln -s --force ${ovmfpackage}/FV/OVMF_VARS{,.ms}.fd /run/${dirName}/nix-ovmf/
+              ''
+            )}
+
+            # Symlink hooks to /var/lib/libvirt
             ${concatStringsSep "\n" (
-              mapAttrsToList (
-                name: value: "ln -s --force ${value} /var/lib/${dirName}/hooks/${driver}.d/${name}"
-              ) cfg.hooks.${driver}
+              map (driver: ''
+                mkdir -p /var/lib/${dirName}/hooks/${driver}.d
+                rm -rf /var/lib/${dirName}/hooks/${driver}.d/*
+                ${concatStringsSep "\n" (
+                  mapAttrsToList (
+                    name: value: "ln -s --force ${value} /var/lib/${dirName}/hooks/${driver}.d/${name}"
+                  ) cfg.hooks.${driver}
+                )}
+              '') (attrNames cfg.hooks)
             )}
-          '') (attrNames cfg.hooks)
-        )}
-      '';
+          '';
+
+          serviceConfig = {
+            Type = "oneshot";
+            RuntimeDirectoryPreserve = "yes";
+            LogsDirectory = subDirs [ "qemu" ];
+            RuntimeDirectory = subDirs [
+              "nix-emulators"
+              "nix-helpers"
+              "nix-ovmf"
+            ];
+            StateDirectory = subDirs [ "dnsmasq" ];
+          };
+        };
+      }
+    ];
 
-      serviceConfig = {
-        Type = "oneshot";
-        RuntimeDirectoryPreserve = "yes";
-        LogsDirectory = subDirs [ "qemu" ];
-        RuntimeDirectory = subDirs [
-          "nix-emulators"
-          "nix-helpers"
-          "nix-ovmf"
+    systemd.sockets =
+      let
+        commonVariants = [
+          ""
+          "-ro"
+          "-admin"
         ];
-        StateDirectory = subDirs [ "dnsmasq" ];
-      };
-    };
-
-    systemd.services.libvirtd = {
-      wantedBy = [ "multi-user.target" ];
-      requires = [ "libvirtd-config.service" ];
-      after = [ "libvirtd-config.service" ] ++ optional vswitch.enable "ovs-vswitchd.service";
-
-      environment.LIBVIRTD_ARGS = escapeShellArgs (
-        [
-          "--config"
-          configFile
-          "--timeout"
-          "120" # from ${libvirt}/var/lib/sysconfig/libvirtd
-        ]
-        ++ cfg.extraOptions
-      );
-
-      path =
-        [
-          cfg.qemu.package
-          pkgs.netcat
-        ] # libvirtd requires qemu-img to manage disk images
-        ++ optional vswitch.enable vswitch.package
-        ++ optional cfg.qemu.swtpm.enable cfg.qemu.swtpm.package;
-
-      serviceConfig = {
-        Type = "notify";
-        KillMode = "process"; # when stopping, leave the VMs alone
-        Restart = "no";
-        OOMScoreAdjust = "-999";
-      };
-      restartIfChanged = false;
-    };
-
-    systemd.services.virtchd = {
-      path = [ pkgs.cloud-hypervisor ];
-    };
 
-    systemd.services.libvirt-guests = {
-      wantedBy = [ "multi-user.target" ];
-      requires = [ "libvirtd.service" ];
-      after = [ "libvirtd.service" ];
-      path = with pkgs; [
-        coreutils
-        gawk
-        cfg.package
-      ];
-      restartIfChanged = false;
-
-      environment.ON_BOOT = "${cfg.onBoot}";
-      environment.ON_SHUTDOWN = "${cfg.onShutdown}";
-      environment.PARALLEL_SHUTDOWN = "${toString cfg.parallelShutdown}";
-      environment.SHUTDOWN_TIMEOUT = "${toString cfg.shutdownTimeout}";
-      environment.START_DELAY = "${toString cfg.startDelay}";
-    };
-
-    systemd.sockets.virtlogd = {
-      description = "Virtual machine log manager socket";
-      wantedBy = [ "sockets.target" ];
-      listenStreams = [ "/run/${dirName}/virtlogd-sock" ];
-    };
-
-    systemd.services.virtlogd = {
-      description = "Virtual machine log manager";
-      serviceConfig.ExecStart = "@${cfg.package}/sbin/virtlogd virtlogd";
-      restartIfChanged = false;
-    };
-
-    systemd.sockets.virtlockd = {
-      description = "Virtual machine lock manager socket";
-      wantedBy = [ "sockets.target" ];
-      listenStreams = [ "/run/${dirName}/virtlockd-sock" ];
-    };
+        daemons = [
+          "virtqemud"
+          "virtinterfaced"
+          "virtnetworkd"
+          "virtnodedevd"
+          "virtnwfilterd"
+          "virtsecretd"
+          "virtstoraged"
+          "virtlogd"
+        ];
 
-    systemd.services.virtlockd = {
-      description = "Virtual machine lock manager";
-      serviceConfig.ExecStart = "@${cfg.package}/sbin/virtlockd virtlockd";
-      restartIfChanged = false;
-    };
+        proxyDaemon = {
+          name = "virtproxyd";
+          extraSockets = [ "-tls" ];
+        };
 
-    # https://libvirt.org/daemons.html#monolithic-systemd-integration
-    systemd.sockets.libvirtd.wantedBy = [ "sockets.target" ];
+        mkDaemonSockets =
+          daemon:
+          let
+            variants =
+              if builtins.isAttrs daemon then commonVariants ++ daemon.extraSockets else commonVariants;
+            baseName = if builtins.isAttrs daemon then daemon.name else daemon;
+          in
+          builtins.listToAttrs (
+            map (variant: {
+              name = "${baseName}${variant}";
+              value = {
+                wantedBy = [ "sockets.target" ];
+              };
+            }) variants
+          );
+
+        allDaemons = daemons ++ [ proxyDaemon ];
+      in
+      lib.foldl' (acc: daemon: acc // (mkDaemonSockets daemon)) { } allDaemons;
 
     systemd.tmpfiles.rules =
       let
diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 7d5b81ad8c24..f035dc3dda7d 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -391,9 +391,10 @@ stdenv.mkDerivation rec {
       for f in $out/lib/systemd/system/*.service ; do
         substituteInPlace $f --replace /bin/kill ${coreutils}/bin/kill
       done
-      rm $out/lib/systemd/system/{virtlockd,virtlogd}.*
-      wrapProgram $out/sbin/libvirtd \
-        --prefix PATH : /run/libvirt/nix-emulators:${binPath}
+      for f in $out/sbin/* ; do
+        wrapProgram $f \
+          --prefix PATH : /run/libvirt/nix-emulators:${binPath}
+      done
     '';
 
   passthru.updateScript = writeScript "update-libvirt" ''
