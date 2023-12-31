From: "outfoxxed" <outfoxxed@outfoxxed.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/acpid: refactor and add initrd support
Date: Sun, 31 Dec 2023 11:44:30 +0000
Message-ID: <277898.patch.e68c5f2d69b0@nixpkgs.nixlore.dev>
In-Reply-To: <277898@nixpkgs.nixlore.dev>
References: <277898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277898/commits/e68c5f2d69b0ccb08504736dd5df868ad2efc71f
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/acpid.nix | 276 ++++++++++++----------
 1 file changed, 156 insertions(+), 120 deletions(-)

diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
index 821f4ef205fc..f288ac30ce1c 100644
--- a/nixos/modules/services/hardware/acpid.nix
+++ b/nixos/modules/services/hardware/acpid.nix
@@ -3,153 +3,189 @@
 with lib;
 
 let
-  cfg = config.services.acpid;
-
-  canonicalHandlers = {
-    powerEvent = {
-      event = "button/power.*";
-      action = cfg.powerEventCommands;
-    };
-
-    lidEvent = {
-      event = "button/lid.*";
-      action = cfg.lidEventCommands;
-    };
-
-    acEvent = {
-      event = "ac_adapter.*";
-      action = cfg.acEventCommands;
-    };
-  };
-
-  acpiConfDir = pkgs.runCommand "acpi-events" { preferLocalBuild = true; }
-    ''
-      mkdir -p $out
-      ${
-        # Generate a configuration file for each event. (You can't have
-        # multiple events in one config file...)
-        let f = name: handler:
-          ''
-            fn=$out/${name}
-            echo "event=${handler.event}" > $fn
-            echo "action=${pkgs.writeShellScriptBin "${name}.sh" handler.action }/bin/${name}.sh '%e'" >> $fn
-          '';
-        in concatStringsSep "\n" (mapAttrsToList f (canonicalHandlers // cfg.handlers))
-      }
+  stage1Cfg = config.boot.initrd.services.acpid;
+  stage2Cfg = config.services.acpid;
+
+  # Created as a single derivation for simpler use in initrd
+  mkAcpiHandlers = handlers: let
+    mkScript = name: handler: ''
+      echo ${lib.escapeShellArg handler.action} > "$out/scripts/${name}.sh"
+      chmod +x "$out/scripts/${name}.sh"
     '';
 
-in
-
-{
-
-  ###### interface
+    mkHandler = name: handler: ''
+      echo "event=${handler.event}" > "$out/handlers/${name}"
+      echo "action=$out/scripts/${name}.sh" >> "$out/handlers/${name}"
+    '';
+  in pkgs.runCommand "acpi-events" { preferLocalBuild = true; } ''
+    mkdir -p $out/scripts
+    mkdir -p $out/handlers
+    ${concatStringsSep "\n" (mapAttrsToList mkScript handlers)}
+    ${concatStringsSep "\n" (mapAttrsToList mkHandler handlers)}
+  '';
+
+  acpiConfFor = cfg: let
+    canonicalHandlers = {
+      powerEvent = {
+        event = "button/power.*";
+        action = cfg.powerEventCommands;
+      };
 
-  options = {
+      lidEvent = {
+        event = "button/lid.*";
+        action = cfg.lidEventCommands;
+      };
 
-    services.acpid = {
+      acEvent = {
+        event = "ac_adapter.*";
+        action = cfg.acEventCommands;
+      };
+    };
+  in mkAcpiHandlers ((lib.filterAttrs (_: handler: handler.action != "") canonicalHandlers) // cfg.handlers);
 
-      enable = mkEnableOption (lib.mdDoc "the ACPI daemon");
+  options = stage2: {
+    enable = mkEnableOption (lib.mdDoc "the ACPI daemon");
+    package = mkPackageOption pkgs "acpid" {};
 
-      logEvents = mkOption {
-        type = types.bool;
-        default = false;
-        description = lib.mdDoc "Log all event activity.";
-      };
+    logEvents = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc "Log all event activity";
+    };
 
-      handlers = mkOption {
-        type = types.attrsOf (types.submodule {
-          options = {
-            event = mkOption {
-              type = types.str;
-              example = literalExpression ''"button/power.*" "button/lid.*" "ac_adapter.*" "button/mute.*" "button/volumedown.*" "cd/play.*" "cd/next.*"'';
-              description = lib.mdDoc "Event type.";
-            };
-
-            action = mkOption {
-              type = types.lines;
-              description = lib.mdDoc "Shell commands to execute when the event is triggered.";
-            };
-          };
-        });
-
-        description = lib.mdDoc ''
-          Event handlers.
-
-          ::: {.note}
-          Handler can be a single command.
-          :::
-        '';
-        default = {};
-        example = {
-          ac-power = {
-            event = "ac_adapter/*";
-            action = ''
-              vals=($1)  # space separated string to array of multiple values
-              case ''${vals[3]} in
-                  00000000)
-                      echo unplugged >> /tmp/acpi.log
-                      ;;
-                  00000001)
-                      echo plugged in >> /tmp/acpi.log
-                      ;;
-                  *)
-                      echo unknown >> /tmp/acpi.log
-                      ;;
-              esac
+    handlers = mkOption {
+      type = types.attrsOf (types.submodule {
+        options = {
+          event = mkOption {
+            type = types.str;
+            description = lib.mdDoc (''
+              Event type
+            '' + lib.optionalString (!stage2) ''
+
+              ::: {.note}
+              Many events will require kernel modules to be available via `boot.initrd.availableKernelModules`.
+              :::
+            '');
+
+            example = literalExpression ''
+              "button/power.*" "button/lid.*" "ac_adapter.*" "button/mute.*" "button/volumedown.*" "cd/play.*" "cd/next.*"
             '';
           };
-        };
-      };
-
-      powerEventCommands = mkOption {
-        type = types.lines;
-        default = "";
-        description = lib.mdDoc "Shell commands to execute on a button/power.* event.";
-      };
 
-      lidEventCommands = mkOption {
-        type = types.lines;
-        default = "";
-        description = lib.mdDoc "Shell commands to execute on a button/lid.* event.";
+          action = mkOption {
+            type = types.lines;
+            description = "Shell commands to execute when the event is triggered";
+          };
+        };
+      });
+
+      description = lib.mdDoc ''
+        Event handlers
+
+        ::: {.note}
+        Handler can be a single command.
+        :::
+      '';
+
+      default = {};
+      example = {
+        ac-power = {
+          event = "ac_adapter/*";
+
+          action = ''
+            vals=($1)  # space separated string to array of multiple values
+            case ''${vals[3]} in
+              00000000)
+                echo unplugged >> /tmp/acpi.log
+                ;;
+              00000001)
+                echo plugged in >> /tmp/acpi.log
+                ;;
+              *)
+                echo unknown >> /tmp/acpi.log
+                ;;
+            esac
+          '';
+        };
       };
+    };
 
-      acEventCommands = mkOption {
-        type = types.lines;
-        default = "";
-        description = lib.mdDoc "Shell commands to execute on an ac_adapter.* event.";
-      };
+    powerEventCommands = mkOption {
+      type = types.lines;
+      default = "";
+      description = "Shell commands to execute on a button/power.* event";
+    };
 
+    lidEventCommands = mkOption {
+      type = types.lines;
+      default = "";
+      description = "Shell commands to execute on a button/lid.* event";
     };
 
+    acEventCommands = mkOption {
+      type = types.lines;
+      default = "";
+      description = "Shell commands to execute on an ac_adapter.* event";
+    };
   };
 
-
-  ###### implementation
-
-  config = mkIf cfg.enable {
-
+  mkConfig = cfg: mkIf cfg.enable {
     systemd.services.acpid = {
       description = "ACPI Daemon";
       documentation = [ "man:acpid(8)" ];
 
-      wantedBy = [ "multi-user.target" ];
+      # Acpid requires /var/run to exist but dosen't create it, and no systemd service seems to create it either.
+      # Note this is only a problem for stage1.
+      script = ''
+        ln -s /run /var/run || true
+
+        ${cfg.package}/bin/acpid \
+          --foreground \
+          --netlink \
+          --confdir "${acpiConfFor cfg}/handlers" \
+          ${lib.optionalString cfg.logEvents "--logevents"}
+      '';
 
-      serviceConfig = {
-        ExecStart = escapeShellArgs
-          ([ "${pkgs.acpid}/bin/acpid"
-             "--foreground"
-             "--netlink"
-             "--confdir" "${acpiConfDir}"
-           ] ++ optional cfg.logEvents "--logevents"
-          );
-      };
       unitConfig = {
         ConditionVirtualization = "!systemd-nspawn";
         ConditionPathExists = [ "/proc/acpi" ];
       };
-
     };
-
   };
+in {
+  options = {
+    services.acpid = options true;
+    boot.initrd.services.acpid = options false;
+  };
+
+  config = mkMerge [
+    (mkConfig stage2Cfg)
+    { boot.initrd = mkConfig stage1Cfg; }
 
+    (mkIf stage2Cfg.enable {
+      systemd.services.acpid.wantedBy = [ "multi-user.target" ];
+    })
+
+    (mkIf stage1Cfg.enable {
+      assertions = [ {
+        assertion = config.boot.initrd.systemd.enable;
+        message = "the acpid module only works with systemd based initrd";
+      } ];
+
+      boot.initrd = {
+        # Add the kernel modules required by each canonical command type if present
+        availableKernelModules = mkMerge [
+          (mkIf (stage1Cfg.powerEventCommands != "" || stage1Cfg.lidEventCommands != "") [ "button" ])
+          (mkIf (stage1Cfg.acEventCommands != "") [ "ac" ])
+        ];
+
+        systemd = {
+          initrdBin = [ stage1Cfg.package ];
+          storePaths = [ (acpiConfFor stage1Cfg) ];
+
+          services.acpid.wantedBy = [ "initrd.target" ];
+        };
+      };
+    })
+  ];
 }
