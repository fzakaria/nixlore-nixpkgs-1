From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/logseq-web: init
Date: Mon, 11 Dec 2023 12:21:40 +0000
Message-ID: <273532.patch.134c875971b9@nixpkgs.nixlore.dev>
In-Reply-To: <273532@nixpkgs.nixlore.dev>
References: <273532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273532/commits/134c875971b96ae2f6b751c5f53cfe0776a0ba48
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/web-apps/logseq-webapp.nix       | 43 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/logseq-webapp.nix                 | 23 ++++++++++
 4 files changed, 68 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/logseq-webapp.nix
 create mode 100644 nixos/tests/logseq-webapp.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 65047bdd110a..f3ef7d960019 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1299,6 +1299,7 @@
   ./services/web-apps/komga.nix
   ./services/web-apps/lanraragi.nix
   ./services/web-apps/lemmy.nix
+  ./services/web-apps/logseq-webapp.nix
   ./services/web-apps/limesurvey.nix
   ./services/web-apps/mainsail.nix
   ./services/web-apps/mastodon.nix
diff --git a/nixos/modules/services/web-apps/logseq-webapp.nix b/nixos/modules/services/web-apps/logseq-webapp.nix
new file mode 100644
index 000000000000..84bbc244bb9d
--- /dev/null
+++ b/nixos/modules/services/web-apps/logseq-webapp.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  pkgs,
+  config,
+  utils,
+  ...
+}:
+let
+
+  cfg = config.services.logseq-webapp;
+
+in
+{
+
+  options.services.logseq-webapp = {
+
+    enable = lib.mkEnableOption (lib.mdDoc "Local-first, non-linear, outliner notebook");
+
+    hostname = lib.mkOption {
+      type = lib.types.str;
+      default = "localhost";
+      description = lib.mdDoc ''
+        The hostname on which to listen.
+      '';
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    services.caddy = {
+      enable = lib.mkDefault true;
+      virtualHosts."http://${cfg.hostname}".extraConfig = ''
+        file_server
+        root * ${pkgs.logseq-webapp}
+      '';
+    };
+
+  };
+
+  meta.maintainers = with lib.maintainers; [ onny ];
+
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6bccc92b9e09..fc5f4115aa9e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -483,6 +483,7 @@ in {
   locate = handleTest ./locate.nix {};
   login = handleTest ./login.nix {};
   logrotate = handleTest ./logrotate.nix {};
+  logseq-webapp = handleTest ./logseq-webapp.nix {};
   loki = handleTest ./loki.nix {};
   luks = handleTest ./luks.nix {};
   lvm2 = handleTest ./lvm2 {};
diff --git a/nixos/tests/logseq-webapp.nix b/nixos/tests/logseq-webapp.nix
new file mode 100644
index 000000000000..b637a593b709
--- /dev/null
+++ b/nixos/tests/logseq-webapp.nix
@@ -0,0 +1,23 @@
+import ./make-test-python.nix ({ pkgs, ... }:
+
+{
+  name = "logseq-webapp";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ onny ];
+  };
+
+  nodes = {
+    machine = { ... }: {
+      services.logseq-webapp.enable = true;
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("caddy.service")
+    machine.wait_for_open_port(80)
+
+    machine.wait_until_succeeds("curl localhost | grep 'open-source platform for knowledge management and collaboration'")
+  '';
+})
