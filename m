From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/local-ai: init
Date: Sun, 09 Mar 2025 17:07:03 +0000
Message-ID: <388472.patch.8bb1b7d19642@nixpkgs.nixlore.dev>
In-Reply-To: <388472@nixpkgs.nixlore.dev>
References: <388472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388472/commits/8bb1b7d19642d32996ba9af69c0aeee270eff85a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |  1 +
 nixos/modules/services/misc/local-ai.nix | 80 ++++++++++++++++++++++++
 pkgs/by-name/lo/local-ai/module.nix      | 77 -----------------------
 3 files changed, 81 insertions(+), 77 deletions(-)
 create mode 100644 nixos/modules/services/misc/local-ai.nix
 delete mode 100644 pkgs/by-name/lo/local-ai/module.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c498c1c61862..bc4df0608d8d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -825,6 +825,7 @@
   ./services/misc/leaps.nix
   ./services/misc/lifecycled.nix
   ./services/misc/llama-cpp.nix
+  ./services/misc/local-ai.nix
   ./services/misc/logkeys.nix
   ./services/misc/mame.nix
   ./services/misc/mbpfan.nix
diff --git a/nixos/modules/services/misc/local-ai.nix b/nixos/modules/services/misc/local-ai.nix
new file mode 100644
index 000000000000..ff91f71c175e
--- /dev/null
+++ b/nixos/modules/services/misc/local-ai.nix
@@ -0,0 +1,80 @@
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.local-ai;
+  inherit (lib) mkOption types;
+in
+{
+  options.services.local-ai = {
+    enable = lib.mkEnableOption "Enable service";
+
+    package = lib.mkPackageOption pkgs "local-ai" { };
+
+    extraArgs = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 8080;
+    };
+
+    threads = mkOption {
+      type = types.int;
+      default = 1;
+    };
+
+    models = mkOption {
+      type = types.either types.package types.str;
+      default = "models";
+    };
+
+    parallelRequests = mkOption {
+      type = types.int;
+      default = 1;
+    };
+
+    logLevel = mkOption {
+      type = types.enum [
+        "error"
+        "warn"
+        "info"
+        "debug"
+        "trace"
+      ];
+      default = "warn";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.local-ai = {
+      wantedBy = [ "multi-user.target" ];
+      environment.LLAMACPP_PARALLEL = toString cfg.parallelRequests;
+      serviceConfig = {
+        DynamicUser = true;
+        ExecStart = lib.escapeShellArgs (
+          [
+            "${cfg.package}/bin/local-ai"
+            "--address=:${toString cfg.port}"
+            "--threads=${toString cfg.threads}"
+            "--localai-config-dir=."
+            "--models-path=${cfg.models}"
+            "--log-level=${cfg.logLevel}"
+          ]
+          ++ lib.optional (cfg.parallelRequests > 1) "--parallel-requests"
+          ++ cfg.extraArgs
+        );
+        RuntimeDirectory = "local-ai";
+        WorkingDirectory = "%t/local-ai";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ onny ];
+
+}
diff --git a/pkgs/by-name/lo/local-ai/module.nix b/pkgs/by-name/lo/local-ai/module.nix
deleted file mode 100644
index cd82ee7406f2..000000000000
--- a/pkgs/by-name/lo/local-ai/module.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  pkgs,
-  config,
-  lib,
-  ...
-}:
-let
-  cfg = config.services.local-ai;
-  inherit (lib) mkOption types;
-in
-{
-  options.services.local-ai = {
-    enable = lib.mkEnableOption "Enable service";
-
-    package = lib.mkPackageOption pkgs "local-ai" { };
-
-    extraArgs = mkOption {
-      type = types.listOf types.str;
-      default = [ ];
-    };
-
-    port = mkOption {
-      type = types.port;
-      default = 8080;
-    };
-
-    threads = mkOption {
-      type = types.int;
-      default = 1;
-    };
-
-    models = mkOption {
-      type = types.either types.package types.str;
-      default = "models";
-    };
-
-    parallelRequests = mkOption {
-      type = types.int;
-      default = 1;
-    };
-
-    logLevel = mkOption {
-      type = types.enum [
-        "error"
-        "warn"
-        "info"
-        "debug"
-        "trace"
-      ];
-      default = "warn";
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.services.local-ai = {
-      wantedBy = [ "multi-user.target" ];
-      environment.LLAMACPP_PARALLEL = toString cfg.parallelRequests;
-      serviceConfig = {
-        DynamicUser = true;
-        ExecStart = lib.escapeShellArgs (
-          [
-            "${cfg.package}/bin/local-ai"
-            "--address=:${toString cfg.port}"
-            "--threads=${toString cfg.threads}"
-            "--localai-config-dir=."
-            "--models-path=${cfg.models}"
-            "--log-level=${cfg.logLevel}"
-          ]
-          ++ lib.optional (cfg.parallelRequests > 1) "--parallel-requests"
-          ++ cfg.extraArgs
-        );
-        RuntimeDirectory = "local-ai";
-        WorkingDirectory = "%t/local-ai";
-      };
-    };
-  };
-}
