From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] init Modular Service Abstraction Layer, proof of concept
Date: Sun, 12 Nov 2023 21:46:37 +0000
Message-ID: <267111.patch.a4700a1489e7@nixpkgs.nixlore.dev>
In-Reply-To: <267111@nixpkgs.nixlore.dev>
References: <267111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267111/commits/a4700a1489e783da78a729ca6370074e0ecef84b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 example/README.md                             | 18 +++++
 example/configuration.nix                     | 23 +++++++
 example/generic-python-http-server.nix        | 36 ++++++++++
 example/nixos-test.nix                        | 22 +++++++
 nixos/modules/module-list.nix                 |  2 +
 nixos/modules/services/abstract/generic.nix   | 23 +++++++
 .../services/abstract/instance/generic.nix    | 65 +++++++++++++++++++
 .../services/abstract/instance/systemd.nix    | 42 ++++++++++++
 nixos/modules/services/abstract/systemd.nix   | 41 ++++++++++++
 9 files changed, 272 insertions(+)
 create mode 100644 example/README.md
 create mode 100644 example/configuration.nix
 create mode 100644 example/generic-python-http-server.nix
 create mode 100644 example/nixos-test.nix
 create mode 100644 nixos/modules/services/abstract/generic.nix
 create mode 100644 nixos/modules/services/abstract/instance/generic.nix
 create mode 100644 nixos/modules/services/abstract/instance/systemd.nix
 create mode 100644 nixos/modules/services/abstract/systemd.nix

diff --git a/example/README.md b/example/README.md
new file mode 100644
index 000000000000..c2b550f5ceda
--- /dev/null
+++ b/example/README.md
@@ -0,0 +1,18 @@
+
+# Module Based Service Abstraction Layer usage example
+
+This directory demonstrates
+ - `configuration.nix`: How to use an abstract service module on NixOS
+ - `generic-python-http-server.nix`: A simple abstract service
+ - `nixos-test.nix`: Make it runnable
+    - `nix build example/nixos-test.nix`
+
+Mess around with the repl
+
+    nix repl -f example/nixos-test.nix
+    nix-repl> nodes.machine.services.abstract.<TAB>
+    args
+    daemon
+    ...
+
+Enjoy!
diff --git a/example/configuration.nix b/example/configuration.nix
new file mode 100644
index 000000000000..6b70eb4af0af
--- /dev/null
+++ b/example/configuration.nix
@@ -0,0 +1,23 @@
+# A NixOS configuration
+{ pkgs, ... }: {
+
+  environment.systemPackages = [ pkgs.hello ]; # Truly NixOS
+
+  services.abstract."serve-nix-manual" = {
+    imports = [ ./generic-python-http-server.nix ];
+    # You could change the port, but the default is sweet
+    # service.port = 8080;
+    service.directory = pkgs.nix.doc;
+  };
+
+  # A service that's distributed with NixOS may look like this.
+  # Doesn't exists yet. Add to specialArgs in a submoduleWith.
+  #
+  # services.abstract."serve-nixpkgs-manual" = { serviceModules, ... }: {
+  #   imports = [ serviceModules.nginx ];
+  #   service.virtualHosts."/" = {
+  #     root = pkgs.nix.doc;
+  #   };
+  # };
+
+}
\ No newline at end of file
diff --git a/example/generic-python-http-server.nix b/example/generic-python-http-server.nix
new file mode 100644
index 000000000000..a052bcd35265
--- /dev/null
+++ b/example/generic-python-http-server.nix
@@ -0,0 +1,36 @@
+{ lib, config, options, pkgs, ... }:
+let
+  inherit (lib) mkOption types;
+  cfg = config.service;
+in
+{
+  # I think `service` could be the place where the service itself is configured.
+  # Alternatively, this could have been `pythonHttpServer`, but then over time
+  # we'd endup with a service module namespace where we don't really know which
+  # names will conflict, whenever we introduce a new generic top level option in
+  # the future.
+  options.service = {
+    port = lib.mkOption {
+      type = types.int;
+      default = 8080;
+      description = ''
+        Port number where the web server should listen.
+      '';
+    };
+    directory = lib.mkOption {
+      type = types.path;
+      description = ''
+        A path to serve over HTTP.
+      '';
+    };
+  };
+
+  config = {
+    # Obligatory relaying of: Warning http.server is not recommended for production. It only implements basic security checks.
+    process = "${pkgs.python3}/bin/python3";
+    args = [
+      "-m" "http.server" (toString cfg.port)
+      "--directory" cfg.directory
+    ];
+  };
+}
\ No newline at end of file
diff --git a/example/nixos-test.nix b/example/nixos-test.nix
new file mode 100644
index 000000000000..f54115930d2f
--- /dev/null
+++ b/example/nixos-test.nix
@@ -0,0 +1,22 @@
+let
+  pkgs = import ../. { };
+  inherit (pkgs.testers) runNixOSTest;
+in
+
+runNixOSTest {
+  name = "abstract-service";
+
+  nodes.machine = { lib, options, ... }: {
+    imports = [
+      ./configuration.nix
+    ];
+
+    # Ignore this. It makes nodes.machine.options appear in
+    # nix repl -f example/nixos-test.nix
+    options.options = lib.mkOption { default = options; };
+  };
+
+  testScript = ''
+    machine.wait_for_open_port(8080);
+  '';
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 00da63992951..e1d926d22bfd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -319,6 +319,8 @@
   ./security/systemd-confinement.nix
   ./security/tpm2.nix
   ./security/wrappers/default.nix
+  ./services/abstract/generic.nix
+  ./services/abstract/systemd.nix
   ./services/admin/meshcentral.nix
   ./services/admin/oxidized.nix
   ./services/admin/pgadmin.nix
diff --git a/nixos/modules/services/abstract/generic.nix b/nixos/modules/services/abstract/generic.nix
new file mode 100644
index 000000000000..be964dd17829
--- /dev/null
+++ b/nixos/modules/services/abstract/generic.nix
@@ -0,0 +1,23 @@
+# This module is valid for all implementations of the service abstraction layer,
+# and might even be vendored from another repo or moved outside of nixpkgs/nixos/
+# into nixpkgs/something.
+
+{ lib, config, options, pkgs, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options = {
+    services.abstract = mkOption {
+      type = types.lazyAttrsOf (types.submoduleWith {
+        modules = [
+          ./instance/generic.nix
+          { _module.args.pkgs = pkgs; }
+        ]; });
+      default = { };
+      description = ''
+        All services that are configured on the system.
+      '';
+    };
+  };
+}
\ No newline at end of file
diff --git a/nixos/modules/services/abstract/instance/generic.nix b/nixos/modules/services/abstract/instance/generic.nix
new file mode 100644
index 000000000000..682696bb5688
--- /dev/null
+++ b/nixos/modules/services/abstract/instance/generic.nix
@@ -0,0 +1,65 @@
+# This corresponds to the arguments of createManagedProcess in svanderburg's proposal
+{ lib, config, options, ... }:
+let
+  inherit (lib) literalExpression mkOption types;
+  pathOrStr = types.coercedTo types.path (x: "${x}") types.str;
+in
+{
+  options = {
+    enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to enable the service. A service is enabled by default, because you took the effort to import it.
+      '';
+    };
+    process = mkOption {
+      type = pathOrStr;
+      description = ''
+        When this property is specified, it translates both to: {option}`foreground.process` and {option}`daemon.process`.
+      '';
+    };
+    foreground = {
+      process = lib.mkOption {
+        type  = pathOrStr;
+        description = ''
+          Path to an executable that launches a process in foreground mode.
+        '';
+        default = config.process;
+      };
+      args = lib.mkOption {
+        type = types.listOf pathOrStr;
+        description = ''
+          Arguments to pass to the {option}`foreground.process`.
+        '';
+        default = config.args;
+        defaultText = literalExpression "config.args";
+      };
+    };
+    daemon = {
+      process = lib.mkOption {
+        type = pathOrStr;
+        description = ''
+          Path to an executable that launches a process in daemon mode.
+        '';
+        default = config.process;
+      };
+      args = lib.mkOption {
+        type = types.listOf pathOrStr;
+        description = ''
+          Arguments to pass to the {option}`daemon.process`.
+        '';
+        default = config.args;
+        defaultText = literalExpression "config.args";
+      };
+    };
+    args = lib.mkOption {
+      type = types.listOf pathOrStr;
+      description = ''
+        Arguments to pass to the `foreground.process` or `daemon.process`. In other words, these arguments are passed regardless of process manager choice.
+      '';
+      default = [];
+    };
+    # TODO more from svanderburg's proposal. Look for the list of properties after defining `createManagedProcess`
+  };
+}
\ No newline at end of file
diff --git a/nixos/modules/services/abstract/instance/systemd.nix b/nixos/modules/services/abstract/instance/systemd.nix
new file mode 100644
index 000000000000..0c420741ff03
--- /dev/null
+++ b/nixos/modules/services/abstract/instance/systemd.nix
@@ -0,0 +1,42 @@
+{ lib, config, options, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options = {
+    systemd.services = lib.mkOption {
+      description = ''
+        This module configures systemd services, with the notable difference that their unit names will be prefixed with the abstract service name.
+
+        This option's value is not suitable for reading, but you can define a module here that interacts with just the unit configuration in the host system configuration.
+      '';
+      # ^ if we don't want to support this, we can add the systemd options that 
+      # we care about here, and combine them into a host system definition
+      # outside the control of this module - in services/abstract/systemd.nix.
+
+      type = types.lazyAttrsOf (types.deferredModuleWith { staticModules = [
+        # TODO Add the modules from systemd? They'll be deduplicated, but
+        #      will generate docs in this part of the hierarchy. Is such duplication
+        #      desirable? Perhaps!
+      ]; });
+    };
+  };
+  config = {
+    # Empty string "" is ok, because it will be prefixed by the abstraction layer
+    # anyway. Actual names here are for when multiple systemd services are needed.
+    # I might have overengineered this for a demonstration :thinking_face:.
+    #
+    # Note that this is the systemd.services option above, not the system one.
+    # This pattern allows a module to do all sorts of systemd stuff if it needs to.
+    systemd.services."" = {
+      description = "TBD add an option for that";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "simple";
+        Restart = "always";
+        RestartSec = "5";
+        ExecStart = [ (lib.escapeShellArgs ([ config.foreground.process ] ++ config.foreground.args)) ];
+      };
+    };
+  };
+}
\ No newline at end of file
diff --git a/nixos/modules/services/abstract/systemd.nix b/nixos/modules/services/abstract/systemd.nix
new file mode 100644
index 000000000000..7f68203e5b2a
--- /dev/null
+++ b/nixos/modules/services/abstract/systemd.nix
@@ -0,0 +1,41 @@
+# This merges systemd support into the generic instance module.
+{ lib, config, options, ... }:
+let
+  inherit (lib) concatMapAttrs mkOption types;
+
+  dash = before: after:
+    # maybe add nice clever escaping?
+    if after == ""
+    then before
+    else "${before}-${after}";
+in
+{
+  # First half of the magic: mix systemd logic into the otherwise abstract services
+  options = {
+    services.abstract = mkOption {
+      type = types.lazyAttrsOf (types.submoduleWith { modules = [ ./instance/systemd.nix ]; });
+    };
+  };
+
+  # Second half of the magic: siphon units that were defined in isolation to the system
+  config = {
+    systemd.services =
+      concatMapAttrs
+        (abstractServiceName: abstractServiceConfig:
+          if abstractServiceConfig.enable
+          then
+            concatMapAttrs
+              (subServiceName: unitModule: {
+                "${dash abstractServiceName subServiceName}" = { ... }: {
+                  imports = [ unitModule ];
+                };
+              })
+              abstractServiceConfig.systemd.services
+          else {})
+        config.services.abstract;
+
+    # systemd.sockets = 
+    #   ... same ...
+
+  };
+}
\ No newline at end of file
