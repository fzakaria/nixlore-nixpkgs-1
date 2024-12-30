From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nixos:_hardware.pulseaudio_=E2=86=92_services.pulse?= =?utf-8?q?audio?=
Date: Mon, 30 Dec 2024 13:08:08 +0000
Message-ID: <369391.patch.1fe8b1a9dce4@nixpkgs.nixlore.dev>
In-Reply-To: <369391@nixpkgs.nixlore.dev>
References: <369391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369391/commits/1fe8b1a9dce42b29171f55d4242a315a9dd49158
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/config/pulseaudio.nix           | 339 -----------------
 nixos/modules/installer/tools/tools.nix       |   2 +-
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/programs/steam.nix              |   2 +-
 nixos/modules/services/audio/jack.nix         |   2 +-
 nixos/modules/services/audio/pulseaudio.nix   | 342 ++++++++++++++++++
 .../services/desktop-managers/lomiri.nix      |   2 +-
 .../services/desktop-managers/plasma6.nix     |   2 +-
 .../services/desktops/pipewire/pipewire.nix   |   4 +-
 .../services/networking/shairport-sync.nix    |   2 +-
 nixos/modules/services/networking/xrdp.nix    |   2 +-
 .../services/x11/desktop-managers/plasma5.nix |   4 +-
 .../services/x11/desktop-managers/xfce.nix    |   2 +-
 .../services/x11/display-managers/gdm.nix     |   2 +-
 .../services/x11/display-managers/xpra.nix    |   4 +-
 nixos/tests/mpd.nix                           |   2 +-
 nixos/tests/pulseaudio.nix                    |   2 +-
 nixos/tests/xrdp-with-audio-pulseaudio.nix    |   4 +-
 .../python-modules/soundcard/test.nix         |   4 +-
 20 files changed, 366 insertions(+), 361 deletions(-)
 delete mode 100644 nixos/modules/config/pulseaudio.nix
 create mode 100644 nixos/modules/services/audio/pulseaudio.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 39e75a30446e..b1cbf7a57b59 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -135,6 +135,8 @@
 
 - `programs.less.lessopen` is now null by default. To restore the previous behaviour, set it to `''|${lib.getExe' pkgs.lesspipe "lesspipe.sh"} %s''`.
 
+- `hardware.pulseaudio` has been renamed to `services.pulseaudio`.  The deprecated option names will continue to work, but causes a warning.
+
 - `minetest` has been renamed to `luanti` to match the upstream name change but aliases have been added. The new name hasn't resulted in many changes as of yet but older references to minetest should be sunset. See the [new name announcement](https://blog.minetest.net/2024/10/13/Introducing-Our-New-Name/) for more details.
 
 - `racket_7_9` has been removed, as it is insecure. It is recommended to use Racket 8 instead.
diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
deleted file mode 100644
index 2a28f26eb2c0..000000000000
--- a/nixos/modules/config/pulseaudio.nix
+++ /dev/null
@@ -1,339 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-
-  cfg = config.hardware.pulseaudio;
-
-  hasZeroconf =
-    let
-      z = cfg.zeroconf;
-    in
-    z.publish.enable || z.discovery.enable;
-
-  overriddenPackage = cfg.package.override (
-    lib.optionalAttrs hasZeroconf { zeroconfSupport = true; }
-  );
-  binary = "${lib.getBin overriddenPackage}/bin/pulseaudio";
-  binaryNoDaemon = "${binary} --daemonize=no";
-
-  # Forces 32bit pulseaudio and alsa-plugins to be built/supported for apps
-  # using 32bit alsa on 64bit linux.
-  enable32BitAlsaPlugins =
-    cfg.support32Bit
-    && pkgs.stdenv.hostPlatform.isx86_64
-    && (pkgs.pkgsi686Linux.alsa-lib != null && pkgs.pkgsi686Linux.libpulseaudio != null);
-
-  myConfigFile =
-    let
-      addModuleIf = cond: mod: lib.optionalString cond "load-module ${mod}";
-      allAnon = lib.optional cfg.tcp.anonymousClients.allowAll "auth-anonymous=1";
-      ipAnon =
-        let
-          a = cfg.tcp.anonymousClients.allowedIpRanges;
-        in
-        lib.optional (a != [ ]) ''auth-ip-acl=${lib.concatStringsSep ";" a}'';
-    in
-    pkgs.writeTextFile {
-      name = "default.pa";
-      text = ''
-        .include ${cfg.configFile}
-        ${addModuleIf cfg.zeroconf.publish.enable "module-zeroconf-publish"}
-        ${addModuleIf cfg.zeroconf.discovery.enable "module-zeroconf-discover"}
-        ${addModuleIf cfg.tcp.enable (
-          lib.concatStringsSep " " ([ "module-native-protocol-tcp" ] ++ allAnon ++ ipAnon)
-        )}
-        ${addModuleIf config.services.jack.jackd.enable "module-jack-sink"}
-        ${addModuleIf config.services.jack.jackd.enable "module-jack-source"}
-        ${cfg.extraConfig}
-      '';
-    };
-
-  ids = config.ids;
-
-  uid = ids.uids.pulseaudio;
-  gid = ids.gids.pulseaudio;
-
-  stateDir = "/run/pulse";
-
-  # Create pulse/client.conf even if PulseAudio is disabled so
-  # that we can disable the autospawn feature in programs that
-  # are built with PulseAudio support (like KDE).
-  clientConf = pkgs.writeText "client.conf" ''
-    autospawn=no
-    ${cfg.extraClientConf}
-  '';
-
-  # Write an /etc/asound.conf that causes all ALSA applications to
-  # be re-routed to the PulseAudio server through ALSA's Pulse
-  # plugin.
-  alsaConf = ''
-    pcm_type.pulse {
-      libs.native = ${pkgs.alsa-plugins}/lib/alsa-lib/libasound_module_pcm_pulse.so ;
-      ${lib.optionalString enable32BitAlsaPlugins "libs.32Bit = ${pkgs.pkgsi686Linux.alsa-plugins}/lib/alsa-lib/libasound_module_pcm_pulse.so ;"}
-    }
-    pcm.!default {
-      type pulse
-      hint.description "Default Audio Device (via PulseAudio)"
-    }
-    ctl_type.pulse {
-      libs.native = ${pkgs.alsa-plugins}/lib/alsa-lib/libasound_module_ctl_pulse.so ;
-      ${lib.optionalString enable32BitAlsaPlugins "libs.32Bit = ${pkgs.pkgsi686Linux.alsa-plugins}/lib/alsa-lib/libasound_module_ctl_pulse.so ;"}
-    }
-    ctl.!default {
-      type pulse
-    }
-  '';
-
-in
-{
-
-  options = {
-
-    hardware.pulseaudio = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to enable the PulseAudio sound server.
-        '';
-      };
-
-      systemWide = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          If false, a PulseAudio server is launched automatically for
-          each user that tries to use the sound system. The server runs
-          with user privileges. If true, one system-wide PulseAudio
-          server is launched on boot, running as the user "pulse", and
-          only users in the "pulse-access" group will have access to the server.
-          Please read the PulseAudio documentation for more details.
-
-          Don't enable this option unless you know what you are doing.
-        '';
-      };
-
-      support32Bit = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = ''
-          Whether to include the 32-bit pulseaudio libraries in the system or not.
-          This is only useful on 64-bit systems and currently limited to x86_64-linux.
-        '';
-      };
-
-      configFile = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        description = ''
-          The path to the default configuration options the PulseAudio server
-          should use. By default, the "default.pa" configuration
-          from the PulseAudio distribution is used.
-        '';
-      };
-
-      extraConfig = lib.mkOption {
-        type = lib.types.lines;
-        default = "";
-        description = ''
-          Literal string to append to `configFile`
-          and the config file generated by the pulseaudio module.
-        '';
-      };
-
-      extraClientConf = lib.mkOption {
-        type = lib.types.lines;
-        default = "";
-        description = ''
-          Extra configuration appended to pulse/client.conf file.
-        '';
-      };
-
-      package = lib.mkOption {
-        type = lib.types.package;
-        default = if config.services.jack.jackd.enable then pkgs.pulseaudioFull else pkgs.pulseaudio;
-        defaultText = lib.literalExpression "pkgs.pulseaudio";
-        example = lib.literalExpression "pkgs.pulseaudioFull";
-        description = ''
-          The PulseAudio derivation to use.  This can be used to enable
-          features (such as JACK support, Bluetooth) via the
-          `pulseaudioFull` package.
-        '';
-      };
-
-      extraModules = lib.mkOption {
-        type = lib.types.listOf lib.types.package;
-        default = [ ];
-        example = lib.literalExpression "[ pkgs.pulseaudio-modules-bt ]";
-        description = ''
-          Extra pulseaudio modules to use. This is intended for out-of-tree
-          pulseaudio modules like extra bluetooth codecs.
-
-          Extra modules take precedence over built-in pulseaudio modules.
-        '';
-      };
-
-      daemon = {
-        logLevel = lib.mkOption {
-          type = lib.types.str;
-          default = "notice";
-          description = ''
-            The log level that the system-wide pulseaudio daemon should use,
-            if activated.
-          '';
-        };
-
-        config = lib.mkOption {
-          type = lib.types.attrsOf lib.types.unspecified;
-          default = { };
-          description = "Config of the pulse daemon. See `man pulse-daemon.conf`.";
-          example = lib.literalExpression ''{ realtime-scheduling = "yes"; }'';
-        };
-      };
-
-      zeroconf = {
-        discovery.enable = lib.mkEnableOption "discovery of pulseaudio sinks in the local network";
-        publish.enable = lib.mkEnableOption "publishing the pulseaudio sink in the local network";
-      };
-
-      # TODO: enable by default?
-      tcp = {
-        enable = lib.mkEnableOption "tcp streaming support";
-
-        anonymousClients = {
-          allowAll = lib.mkEnableOption "all anonymous clients to stream to the server";
-          allowedIpRanges = lib.mkOption {
-            type = lib.types.listOf lib.types.str;
-            default = [ ];
-            example = lib.literalExpression ''[ "127.0.0.1" "192.168.1.0/24" ]'';
-            description = ''
-              A list of IP subnets that are allowed to stream to the server.
-            '';
-          };
-        };
-      };
-
-    };
-
-  };
-
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        environment.etc."pulse/client.conf".source = clientConf;
-
-        environment.systemPackages = [ overriddenPackage ];
-
-        environment.etc = {
-          "alsa/conf.d/99-pulseaudio.conf".text = alsaConf;
-
-          "pulse/daemon.conf".source = pkgs.writeText "daemon.conf" (
-            lib.generators.toKeyValue { } cfg.daemon.config
-          );
-
-          "openal/alsoft.conf".source = pkgs.writeText "alsoft.conf" "drivers=pulse";
-
-          "libao.conf".source = pkgs.writeText "libao.conf" "default_driver=pulse";
-        };
-
-        hardware.pulseaudio.configFile = lib.mkDefault "${lib.getBin overriddenPackage}/etc/pulse/default.pa";
-
-        # Disable flat volumes to enable relative ones
-        hardware.pulseaudio.daemon.config.flat-volumes = lib.mkDefault "no";
-
-        # Upstream defaults to speex-float-1 which results in audible artifacts
-        hardware.pulseaudio.daemon.config.resample-method = lib.mkDefault "speex-float-5";
-
-        # Allow PulseAudio to get realtime priority using rtkit.
-        security.rtkit.enable = true;
-
-        systemd.packages = [ overriddenPackage ];
-
-        # PulseAudio is packaged with udev rules to handle various audio device quirks
-        services.udev.packages = [ overriddenPackage ];
-      }
-
-      (lib.mkIf (cfg.extraModules != [ ]) {
-        hardware.pulseaudio.daemon.config.dl-search-path =
-          let
-            overriddenModules = builtins.map (
-              drv: drv.override { pulseaudio = overriddenPackage; }
-            ) cfg.extraModules;
-            modulePaths =
-              builtins.map (drv: "${drv}/lib/pulseaudio/modules")
-                # User-provided extra modules take precedence
-                (overriddenModules ++ [ overriddenPackage ]);
-          in
-          lib.concatStringsSep ":" modulePaths;
-      })
-
-      (lib.mkIf hasZeroconf {
-        services.avahi.enable = true;
-      })
-      (lib.mkIf cfg.zeroconf.publish.enable {
-        services.avahi.publish.enable = true;
-        services.avahi.publish.userServices = true;
-      })
-
-      (lib.mkIf (!cfg.systemWide) {
-        environment.etc = {
-          "pulse/default.pa".source = myConfigFile;
-        };
-        systemd.user = {
-          services.pulseaudio =
-            {
-              restartIfChanged = true;
-              serviceConfig = {
-                RestartSec = "500ms";
-                PassEnvironment = "DISPLAY";
-              };
-            }
-            // lib.optionalAttrs config.services.jack.jackd.enable {
-              environment.JACK_PROMISCUOUS_SERVER = "jackaudio";
-            };
-          sockets.pulseaudio = {
-            wantedBy = [ "sockets.target" ];
-          };
-        };
-      })
-
-      (lib.mkIf cfg.systemWide {
-        users.users.pulse = {
-          # For some reason, PulseAudio wants UID == GID.
-          uid =
-            assert uid == gid;
-            uid;
-          group = "pulse";
-          extraGroups = [ "audio" ];
-          description = "PulseAudio system service user";
-          home = stateDir;
-          homeMode = "755";
-          createHome = true;
-          isSystemUser = true;
-        };
-
-        users.groups.pulse.gid = gid;
-        users.groups.pulse-access = { };
-
-        systemd.services.pulseaudio = {
-          description = "PulseAudio System-Wide Server";
-          wantedBy = [ "sound.target" ];
-          before = [ "sound.target" ];
-          environment.PULSE_RUNTIME_PATH = stateDir;
-          serviceConfig = {
-            Type = "notify";
-            ExecStart = "${binaryNoDaemon} --log-level=${cfg.daemon.logLevel} --system -n --file=${myConfigFile}";
-            Restart = "on-failure";
-            RestartSec = "500ms";
-          };
-        };
-
-        environment.variables.PULSE_COOKIE = "${stateDir}/.config/pulse/cookie";
-      })
-    ]
-  );
-
-}
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 54ddab6092bf..85ad59698b20 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -96,7 +96,7 @@ let
       # services.printing.enable = true;
 
       # Enable sound.
-      # hardware.pulseaudio.enable = true;
+      # services.pulseaudio.enable = true;
       # OR
       # services.pipewire = {
       #   enable = true;
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 92e8db5ee8e1..ddfccc1f7a5e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -22,7 +22,6 @@
   ./config/nix-remote-build.nix
   ./config/nsswitch.nix
   ./config/power-management.nix
-  ./config/pulseaudio.nix
   ./config/qt.nix
   ./config/resolvconf.nix
   ./config/shells-environment.nix
@@ -406,6 +405,7 @@
   ./services/audio/mympd.nix
   ./services/audio/navidrome.nix
   ./services/audio/networkaudiod.nix
+  ./services/audio/pulseaudio.nix
   ./services/audio/roon-bridge.nix
   ./services/audio/roon-server.nix
   ./services/audio/slimserver.nix
diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index dab8425721c5..4ac3922f061d 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -197,7 +197,7 @@ in {
     services.displayManager.sessionPackages = lib.mkIf cfg.gamescopeSession.enable [ gamescopeSessionFile ];
 
     # enable 32bit pulseaudio/pipewire support if needed
-    hardware.pulseaudio.support32Bit = config.hardware.pulseaudio.enable;
+    services.pulseaudio.support32Bit = config.services.pulseaudio.enable;
     services.pipewire.alsa.support32Bit = config.services.pipewire.alsa.enable;
 
     hardware.steam-hardware.enable = true;
diff --git a/nixos/modules/services/audio/jack.nix b/nixos/modules/services/audio/jack.nix
index 476bd40c10e1..0a936447b14b 100644
--- a/nixos/modules/services/audio/jack.nix
+++ b/nixos/modules/services/audio/jack.nix
@@ -258,7 +258,7 @@ in
           {
             User = "jackaudio";
             SupplementaryGroups = lib.optional (
-              config.hardware.pulseaudio.enable && !config.hardware.pulseaudio.systemWide
+              config.services.pulseaudio.enable && !config.services.pulseaudio.systemWide
             ) "users";
             ExecStart = "${cfg.jackd.package}/bin/jackd ${lib.escapeShellArgs cfg.jackd.extraOptions}";
             LimitRTPRIO = 99;
diff --git a/nixos/modules/services/audio/pulseaudio.nix b/nixos/modules/services/audio/pulseaudio.nix
new file mode 100644
index 000000000000..6724e9a32f94
--- /dev/null
+++ b/nixos/modules/services/audio/pulseaudio.nix
@@ -0,0 +1,342 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+
+  cfg = config.services.pulseaudio;
+
+  hasZeroconf =
+    let
+      z = cfg.zeroconf;
+    in
+    z.publish.enable || z.discovery.enable;
+
+  overriddenPackage = cfg.package.override (
+    lib.optionalAttrs hasZeroconf { zeroconfSupport = true; }
+  );
+  binary = "${lib.getBin overriddenPackage}/bin/pulseaudio";
+  binaryNoDaemon = "${binary} --daemonize=no";
+
+  # Forces 32bit pulseaudio and alsa-plugins to be built/supported for apps
+  # using 32bit alsa on 64bit linux.
+  enable32BitAlsaPlugins =
+    cfg.support32Bit
+    && pkgs.stdenv.hostPlatform.isx86_64
+    && (pkgs.pkgsi686Linux.alsa-lib != null && pkgs.pkgsi686Linux.libpulseaudio != null);
+
+  myConfigFile =
+    let
+      addModuleIf = cond: mod: lib.optionalString cond "load-module ${mod}";
+      allAnon = lib.optional cfg.tcp.anonymousClients.allowAll "auth-anonymous=1";
+      ipAnon =
+        let
+          a = cfg.tcp.anonymousClients.allowedIpRanges;
+        in
+        lib.optional (a != [ ]) ''auth-ip-acl=${lib.concatStringsSep ";" a}'';
+    in
+    pkgs.writeTextFile {
+      name = "default.pa";
+      text = ''
+        .include ${cfg.configFile}
+        ${addModuleIf cfg.zeroconf.publish.enable "module-zeroconf-publish"}
+        ${addModuleIf cfg.zeroconf.discovery.enable "module-zeroconf-discover"}
+        ${addModuleIf cfg.tcp.enable (
+          lib.concatStringsSep " " ([ "module-native-protocol-tcp" ] ++ allAnon ++ ipAnon)
+        )}
+        ${addModuleIf config.services.jack.jackd.enable "module-jack-sink"}
+        ${addModuleIf config.services.jack.jackd.enable "module-jack-source"}
+        ${cfg.extraConfig}
+      '';
+    };
+
+  ids = config.ids;
+
+  uid = ids.uids.pulseaudio;
+  gid = ids.gids.pulseaudio;
+
+  stateDir = "/run/pulse";
+
+  # Create pulse/client.conf even if PulseAudio is disabled so
+  # that we can disable the autospawn feature in programs that
+  # are built with PulseAudio support (like KDE).
+  clientConf = pkgs.writeText "client.conf" ''
+    autospawn=no
+    ${cfg.extraClientConf}
+  '';
+
+  # Write an /etc/asound.conf that causes all ALSA applications to
+  # be re-routed to the PulseAudio server through ALSA's Pulse
+  # plugin.
+  alsaConf = ''
+    pcm_type.pulse {
+      libs.native = ${pkgs.alsa-plugins}/lib/alsa-lib/libasound_module_pcm_pulse.so ;
+      ${lib.optionalString enable32BitAlsaPlugins "libs.32Bit = ${pkgs.pkgsi686Linux.alsa-plugins}/lib/alsa-lib/libasound_module_pcm_pulse.so ;"}
+    }
+    pcm.!default {
+      type pulse
+      hint.description "Default Audio Device (via PulseAudio)"
+    }
+    ctl_type.pulse {
+      libs.native = ${pkgs.alsa-plugins}/lib/alsa-lib/libasound_module_ctl_pulse.so ;
+      ${lib.optionalString enable32BitAlsaPlugins "libs.32Bit = ${pkgs.pkgsi686Linux.alsa-plugins}/lib/alsa-lib/libasound_module_ctl_pulse.so ;"}
+    }
+    ctl.!default {
+      type pulse
+    }
+  '';
+
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule [ "hardware" "pulseaudio" ] [ "services" "pulseaudio" ])
+  ];
+
+  options = {
+
+    services.pulseaudio = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to enable the PulseAudio sound server.
+        '';
+      };
+
+      systemWide = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          If false, a PulseAudio server is launched automatically for
+          each user that tries to use the sound system. The server runs
+          with user privileges. If true, one system-wide PulseAudio
+          server is launched on boot, running as the user "pulse", and
+          only users in the "pulse-access" group will have access to the server.
+          Please read the PulseAudio documentation for more details.
+
+          Don't enable this option unless you know what you are doing.
+        '';
+      };
+
+      support32Bit = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to include the 32-bit pulseaudio libraries in the system or not.
+          This is only useful on 64-bit systems and currently limited to x86_64-linux.
+        '';
+      };
+
+      configFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        description = ''
+          The path to the default configuration options the PulseAudio server
+          should use. By default, the "default.pa" configuration
+          from the PulseAudio distribution is used.
+        '';
+      };
+
+      extraConfig = lib.mkOption {
+        type = lib.types.lines;
+        default = "";
+        description = ''
+          Literal string to append to `configFile`
+          and the config file generated by the pulseaudio module.
+        '';
+      };
+
+      extraClientConf = lib.mkOption {
+        type = lib.types.lines;
+        default = "";
+        description = ''
+          Extra configuration appended to pulse/client.conf file.
+        '';
+      };
+
+      package = lib.mkOption {
+        type = lib.types.package;
+        default = if config.services.jack.jackd.enable then pkgs.pulseaudioFull else pkgs.pulseaudio;
+        defaultText = lib.literalExpression "pkgs.pulseaudio";
+        example = lib.literalExpression "pkgs.pulseaudioFull";
+        description = ''
+          The PulseAudio derivation to use.  This can be used to enable
+          features (such as JACK support, Bluetooth) via the
+          `pulseaudioFull` package.
+        '';
+      };
+
+      extraModules = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
+        default = [ ];
+        example = lib.literalExpression "[ pkgs.pulseaudio-modules-bt ]";
+        description = ''
+          Extra pulseaudio modules to use. This is intended for out-of-tree
+          pulseaudio modules like extra bluetooth codecs.
+
+          Extra modules take precedence over built-in pulseaudio modules.
+        '';
+      };
+
+      daemon = {
+        logLevel = lib.mkOption {
+          type = lib.types.str;
+          default = "notice";
+          description = ''
+            The log level that the system-wide pulseaudio daemon should use,
+            if activated.
+          '';
+        };
+
+        config = lib.mkOption {
+          type = lib.types.attrsOf lib.types.unspecified;
+          default = { };
+          description = "Config of the pulse daemon. See `man pulse-daemon.conf`.";
+          example = lib.literalExpression ''{ realtime-scheduling = "yes"; }'';
+        };
+      };
+
+      zeroconf = {
+        discovery.enable = lib.mkEnableOption "discovery of pulseaudio sinks in the local network";
+        publish.enable = lib.mkEnableOption "publishing the pulseaudio sink in the local network";
+      };
+
+      # TODO: enable by default?
+      tcp = {
+        enable = lib.mkEnableOption "tcp streaming support";
+
+        anonymousClients = {
+          allowAll = lib.mkEnableOption "all anonymous clients to stream to the server";
+          allowedIpRanges = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
+            default = [ ];
+            example = lib.literalExpression ''[ "127.0.0.1" "192.168.1.0/24" ]'';
+            description = ''
+              A list of IP subnets that are allowed to stream to the server.
+            '';
+          };
+        };
+      };
+
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.etc."pulse/client.conf".source = clientConf;
+
+        environment.systemPackages = [ overriddenPackage ];
+
+        environment.etc = {
+          "alsa/conf.d/99-pulseaudio.conf".text = alsaConf;
+
+          "pulse/daemon.conf".source = pkgs.writeText "daemon.conf" (
+            lib.generators.toKeyValue { } cfg.daemon.config
+          );
+
+          "openal/alsoft.conf".source = pkgs.writeText "alsoft.conf" "drivers=pulse";
+
+          "libao.conf".source = pkgs.writeText "libao.conf" "default_driver=pulse";
+        };
+
+        services.pulseaudio.configFile = lib.mkDefault "${lib.getBin overriddenPackage}/etc/pulse/default.pa";
+
+        # Disable flat volumes to enable relative ones
+        services.pulseaudio.daemon.config.flat-volumes = lib.mkDefault "no";
+
+        # Upstream defaults to speex-float-1 which results in audible artifacts
+        services.pulseaudio.daemon.config.resample-method = lib.mkDefault "speex-float-5";
+
+        # Allow PulseAudio to get realtime priority using rtkit.
+        security.rtkit.enable = true;
+
+        systemd.packages = [ overriddenPackage ];
+
+        # PulseAudio is packaged with udev rules to handle various audio device quirks
+        services.udev.packages = [ overriddenPackage ];
+      }
+
+      (lib.mkIf (cfg.extraModules != [ ]) {
+        services.pulseaudio.daemon.config.dl-search-path =
+          let
+            overriddenModules = builtins.map (
+              drv: drv.override { pulseaudio = overriddenPackage; }
+            ) cfg.extraModules;
+            modulePaths =
+              builtins.map (drv: "${drv}/lib/pulseaudio/modules")
+                # User-provided extra modules take precedence
+                (overriddenModules ++ [ overriddenPackage ]);
+          in
+          lib.concatStringsSep ":" modulePaths;
+      })
+
+      (lib.mkIf hasZeroconf {
+        services.avahi.enable = true;
+      })
+      (lib.mkIf cfg.zeroconf.publish.enable {
+        services.avahi.publish.enable = true;
+        services.avahi.publish.userServices = true;
+      })
+
+      (lib.mkIf (!cfg.systemWide) {
+        environment.etc = {
+          "pulse/default.pa".source = myConfigFile;
+        };
+        systemd.user = {
+          services.pulseaudio =
+            {
+              restartIfChanged = true;
+              serviceConfig = {
+                RestartSec = "500ms";
+                PassEnvironment = "DISPLAY";
+              };
+            }
+            // lib.optionalAttrs config.services.jack.jackd.enable {
+              environment.JACK_PROMISCUOUS_SERVER = "jackaudio";
+            };
+          sockets.pulseaudio = {
+            wantedBy = [ "sockets.target" ];
+          };
+        };
+      })
+
+      (lib.mkIf cfg.systemWide {
+        users.users.pulse = {
+          # For some reason, PulseAudio wants UID == GID.
+          uid =
+            assert uid == gid;
+            uid;
+          group = "pulse";
+          extraGroups = [ "audio" ];
+          description = "PulseAudio system service user";
+          home = stateDir;
+          homeMode = "755";
+          createHome = true;
+          isSystemUser = true;
+        };
+
+        users.groups.pulse.gid = gid;
+        users.groups.pulse-access = { };
+
+        systemd.services.pulseaudio = {
+          description = "PulseAudio System-Wide Server";
+          wantedBy = [ "sound.target" ];
+          before = [ "sound.target" ];
+          environment.PULSE_RUNTIME_PATH = stateDir;
+          serviceConfig = {
+            Type = "notify";
+            ExecStart = "${binaryNoDaemon} --log-level=${cfg.daemon.logLevel} --system -n --file=${myConfigFile}";
+            Restart = "on-failure";
+            RestartSec = "500ms";
+          };
+        };
+
+        environment.variables.PULSE_COOKIE = "${stateDir}/.config/pulse/cookie";
+      })
+    ]
+  );
+
+}
diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index 4ddc33fd33c3..6ef9c1a4e01a 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -146,7 +146,7 @@ in
               ayatana-indicator-power
             ]
             ++ lib.optionals config.hardware.bluetooth.enable [ ayatana-indicator-bluetooth ]
-            ++ lib.optionals (config.hardware.pulseaudio.enable || config.services.pipewire.pulse.enable) [
+            ++ lib.optionals (config.services.pulseaudio.enable || config.services.pipewire.pulse.enable) [
               ayatana-indicator-sound
             ]
           )
diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index a30d7ea7a13d..f6be4413fc7d 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -207,7 +207,7 @@ in
         pkgs.obexftp
       ]
       ++ lib.optional config.networking.networkmanager.enable plasma-nm
-      ++ lib.optional config.hardware.pulseaudio.enable plasma-pa
+      ++ lib.optional config.services.pulseaudio.enable plasma-pa
       ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
       ++ lib.optional config.powerManagement.enable powerdevil
       ++ lib.optional config.services.printing.enable print-manager
diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index fcdcd516fadd..91ac32e79c35 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -347,8 +347,8 @@ in
   config = mkIf cfg.enable {
     assertions = [
       {
-        assertion = cfg.audio.enable -> !config.hardware.pulseaudio.enable;
-        message = "Using PipeWire as the sound server conflicts with PulseAudio. This option requires `hardware.pulseaudio.enable` to be set to false";
+        assertion = cfg.audio.enable -> !config.services.pulseaudio.enable;
+        message = "Using PipeWire as the sound server conflicts with PulseAudio. This option requires `services.pulseaudio.enable` to be set to false";
       }
       {
         assertion = cfg.jack.enable -> !config.services.jack.jackd.enable;
diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
index 1ca83493ecfc..aeb5ba6d8160 100644
--- a/nixos/modules/services/networking/shairport-sync.nix
+++ b/nixos/modules/services/networking/shairport-sync.nix
@@ -84,7 +84,7 @@ in
         createHome = true;
         home = "/var/lib/shairport-sync";
         group = cfg.group;
-        extraGroups = [ "audio" ] ++ optional (config.hardware.pulseaudio.enable || config.services.pipewire.pulse.enable) "pulse";
+        extraGroups = [ "audio" ] ++ optional (config.services.pulseaudio.enable || config.services.pipewire.pulse.enable) "pulse";
       };
       groups.${cfg.group} = {};
     };
diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
index d571c6e4d88d..0168bfb5de51 100644
--- a/nixos/modules/services/networking/xrdp.nix
+++ b/nixos/modules/services/networking/xrdp.nix
@@ -135,7 +135,7 @@ in
     (mkIf cfg.audio.enable {
       environment.systemPackages = [ cfg.audio.package ];  # needed for autostart
 
-      hardware.pulseaudio.extraModules = [ cfg.audio.package ];
+      services.pulseaudio.extraModules = [ cfg.audio.package ];
     })
 
     (mkIf cfg.enable {
diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 1401c802a7b1..c792fdaee282 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -292,7 +292,7 @@ in
         # Optional hardware support features
         ++ lib.optionals config.hardware.bluetooth.enable [ bluedevil bluez-qt pkgs.openobex pkgs.obexftp ]
         ++ lib.optional config.networking.networkmanager.enable plasma-nm
-        ++ lib.optional config.hardware.pulseaudio.enable plasma-pa
+        ++ lib.optional config.services.pulseaudio.enable plasma-pa
         ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
         ++ lib.optional config.powerManagement.enable powerdevil
         ++ lib.optional config.services.colord.enable pkgs.colord-kde
@@ -477,7 +477,7 @@ in
         }
         {
           # The user interface breaks without pulse
-          assertion = config.hardware.pulseaudio.enable || (config.services.pipewire.enable && config.services.pipewire.pulse.enable);
+          assertion = config.services.pulseaudio.enable || (config.services.pipewire.enable && config.services.pipewire.pulse.enable);
           message = "Plasma Mobile requires a Pulseaudio compatible sound server.";
         }
       ];
diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index 81f51e315ad8..05f252731f72 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -132,7 +132,7 @@ in
     ] # TODO: NetworkManager doesn't belong here
       ++ optional config.networking.networkmanager.enable networkmanagerapplet
       ++ optional config.powerManagement.enable xfce.xfce4-power-manager
-      ++ optionals (config.hardware.pulseaudio.enable || config.services.pipewire.pulse.enable) [
+      ++ optionals (config.services.pulseaudio.enable || config.services.pipewire.pulse.enable) [
         pavucontrol
         # volume up/down keys support:
         # xfce4-pulseaudio-plugin includes all the functionalities of xfce4-volumed-pulse
diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index a960b546f614..d5bad47e52a4 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -196,7 +196,7 @@ in
       [
         "d /run/gdm/.config 0711 gdm gdm"
       ]
-      ++ lib.optionals config.hardware.pulseaudio.enable [
+      ++ lib.optionals config.services.pulseaudio.enable [
         "d /run/gdm/.config/pulse 0711 gdm gdm"
         "L+ /run/gdm/.config/pulse/${pulseConfig.name} - - - - ${pulseConfig}"
       ]
diff --git a/nixos/modules/services/x11/display-managers/xpra.nix b/nixos/modules/services/x11/display-managers/xpra.nix
index b2ed100fc5ab..67b1751ba8ec 100644
--- a/nixos/modules/services/x11/display-managers/xpra.nix
+++ b/nixos/modules/services/x11/display-managers/xpra.nix
@@ -251,8 +251,8 @@ in
 
     environment.systemPackages = [pkgs.xpra];
 
-    hardware.pulseaudio.enable = mkDefault cfg.pulseaudio;
-    hardware.pulseaudio.systemWide = mkDefault cfg.pulseaudio;
+    services.pulseaudio.enable = mkDefault cfg.pulseaudio;
+    services.pulseaudio.systemWide = mkDefault cfg.pulseaudio;
   };
 
 }
diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
index e268eb573808..36215b780c5d 100644
--- a/nixos/tests/mpd.nix
+++ b/nixos/tests/mpd.nix
@@ -99,7 +99,7 @@ import ./make-test-python.nix (
             musicService = musicService { inherit (defaultMpdCfg) user group musicDirectory; };
           })
           {
-            hardware.pulseaudio = {
+            services.pulseaudio = {
               enable = true;
               systemWide = true;
               tcp.enable = true;
diff --git a/nixos/tests/pulseaudio.nix b/nixos/tests/pulseaudio.nix
index 04bb8612dd62..832696cbc633 100644
--- a/nixos/tests/pulseaudio.nix
+++ b/nixos/tests/pulseaudio.nix
@@ -38,7 +38,7 @@ let
 
           {
             imports = [ ./common/wayland-cage.nix ];
-            hardware.pulseaudio =
+            services.pulseaudio =
               {
                 enable = true;
                 support32Bit = true;
diff --git a/nixos/tests/xrdp-with-audio-pulseaudio.nix b/nixos/tests/xrdp-with-audio-pulseaudio.nix
index 839a2c07aea3..a10e6b85326c 100644
--- a/nixos/tests/xrdp-with-audio-pulseaudio.nix
+++ b/nixos/tests/xrdp-with-audio-pulseaudio.nix
@@ -27,7 +27,7 @@ import ./make-test-python.nix (
           services.xrdp.audio.enable = true;
           services.xrdp.defaultWindowManager = "${pkgs.xterm}/bin/xterm";
 
-          hardware.pulseaudio = {
+          services.pulseaudio = {
             enable = true;
           };
 
@@ -65,7 +65,7 @@ import ./make-test-python.nix (
           services.xrdp.audio.enable = true;
           services.xrdp.defaultWindowManager = "${pkgs.icewm}/bin/icewm";
 
-          hardware.pulseaudio = {
+          services.pulseaudio = {
             enable = true;
           };
         };
diff --git a/pkgs/development/python-modules/soundcard/test.nix b/pkgs/development/python-modules/soundcard/test.nix
index 720e7336cd6a..844544690897 100644
--- a/pkgs/development/python-modules/soundcard/test.nix
+++ b/pkgs/development/python-modules/soundcard/test.nix
@@ -6,8 +6,8 @@
     {
       environment.systemPackages = [ (pkgs.python3.withPackages (ps: [ ps.soundcard ])) ];
 
-      hardware.pulseaudio.enable = true;
-      hardware.pulseaudio.systemWide = true;
+      services.pulseaudio.enable = true;
+      services.pulseaudio.systemWide = true;
 
       virtualisation.qemu.options = [
         "-device virtio-sound-pci,audiodev=my_audiodev"
