From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/cosmic-greeter: init module
Date: Wed, 25 Sep 2024 09:24:24 +0000
Message-ID: <344397.patch.6edf1ecff99a@nixpkgs.nixlore.dev>
In-Reply-To: <344397@nixpkgs.nixlore.dev>
References: <344397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344397/commits/6edf1ecff99ad09b94b6c1c0ae22fbaaecc71f78
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../display-managers/cosmic-greeter.nix       | 93 +++++++++++++++++++
 2 files changed, 94 insertions(+)
 create mode 100644 nixos/modules/services/display-managers/cosmic-greeter.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4a97be04fe7f..6549b704e8b5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -547,6 +547,7 @@
   ./services/development/rstudio-server/default.nix
   ./services/development/zammad.nix
   ./services/display-managers/default.nix
+  ./services/display-managers/cosmic-greeter.nix
   ./services/display-managers/greetd.nix
   ./services/display-managers/sddm.nix
   ./services/display-managers/ly.nix
diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
new file mode 100644
index 000000000000..238c6fadc155
--- /dev/null
+++ b/nixos/modules/services/display-managers/cosmic-greeter.nix
@@ -0,0 +1,93 @@
+# Copyright (c) 2024, Lily Foster <lily@lily.flowers>
+
+# Permission is hereby granted, free of charge, to any person obtaining a copy of
+# this software and associated documentation files (the "Software"), to deal in
+# the Software without restriction, including without limitation the rights to
+# use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of
+# the Software, and to permit persons to whom the Software is furnished to do so,
+# subject to the following conditions:
+
+# The above copyright notice and this permission notice shall be included in all
+# copies or substantial portions of the Software.
+
+# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS
+# FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR
+# COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
+# IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
+# CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
+
+# This module was originally developed independently by lilystarlight in
+# https://github.com/lilyinstarlight/nixos-cosmic and was migrated to nixpkgs by Aleksana.
+
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.displayManager.cosmic-greeter;
+in
+{
+  meta.maintainers = lib.teams.cosmic.members;
+
+  options.services.displayManager.cosmic-greeter = {
+    enable = lib.mkEnableOption "COSMIC greeter";
+  };
+
+  config = lib.mkIf cfg.enable {
+    # greetd config
+    services.greetd = {
+      enable = true;
+      settings = {
+        default_session = {
+          user = "cosmic-greeter";
+          # set syslog identifier to cosmic-greeter to easily query logs
+          command = ''${pkgs.coreutils}/bin/env XCURSOR_THEME="''${XCURSOR_THEME:-Pop}" systemd-cat -t cosmic-greeter ${lib.getExe pkgs.cosmic-comp} ${lib.getExe pkgs.cosmic-greeter}'';
+        };
+      };
+    };
+
+    # daemon for querying background state and such
+    systemd.services.cosmic-greeter-daemon = {
+      wantedBy = [ "multi-user.target" ];
+      before = [ "greetd.service" ];
+      serviceConfig = {
+        Type = "dbus";
+        BusName = "com.system76.CosmicGreeter";
+        ExecStart = "${pkgs.cosmic-greeter}/bin/cosmic-greeter-daemon";
+        Restart = "on-failure";
+      };
+    };
+
+    # FIXME: remove this if createHome works
+    # # greeter user (hardcoded in cosmic-greeter)
+    # systemd.tmpfiles.rules = [
+    #   "d '/var/lib/cosmic-greeter' - cosmic-greeter cosmic-greeter - -"
+    # ];
+
+    users.users.cosmic-greeter = {
+      isSystemUser = true;
+      home = "/var/lib/cosmic-greeter";
+      createHome = true;
+      group = "cosmic-greeter";
+    };
+
+    users.groups.cosmic-greeter = { };
+
+    # required features
+    hardware.graphics.enable = true;
+    services.libinput.enable = true;
+
+    # required dbus services
+    services.accounts-daemon.enable = true;
+
+    # required for authentication
+    security.pam.services.cosmic-greeter = { };
+
+    # dbus definitions
+    services.dbus.packages = with pkgs; [ cosmic-greeter ];
+  };
+}
