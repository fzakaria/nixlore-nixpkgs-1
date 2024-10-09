From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: add `system.build.toplevelFor.<system>`
Date: Wed, 09 Oct 2024 17:18:43 +0000
Message-ID: <347549.patch.e3b22b0e5341@nixpkgs.nixlore.dev>
In-Reply-To: <347549@nixpkgs.nixlore.dev>
References: <347549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347549/commits/e3b22b0e5341d3b1ed8325226dcef877558b8560
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../system/activation/alternate-system.nix    | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 nixos/modules/system/activation/alternate-system.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bf9b3db4b967..aa1634c882a7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1596,6 +1596,7 @@
   ./services/x11/xserver.nix
   ./system/activation/activatable-system.nix
   ./system/activation/activation-script.nix
+  ./system/activation/alternate-system.nix
   ./system/activation/specialisation.nix
   ./system/activation/switchable-system.nix
   ./system/activation/bootspec.nix
diff --git a/nixos/modules/system/activation/alternate-system.nix b/nixos/modules/system/activation/alternate-system.nix
new file mode 100644
index 000000000000..bd9efbe584a7
--- /dev/null
+++ b/nixos/modules/system/activation/alternate-system.nix
@@ -0,0 +1,32 @@
+{
+  config,
+  lib,
+  extendModules,
+  ...
+}:
+
+let
+  forAllSystems = lib.genAttrs lib.systems.flakeExposed;
+in
+{
+  options = {
+    system = forAllSystems (
+      system:
+      lib.mkOption {
+        description = ''
+          Extra configuration when using `system.build.toplevelFor.${system}`
+        '';
+        inherit (extendModules { modules = [ { nixpkgs.system = lib.mkOverride 0 system; } ]; }) type;
+        default = { };
+        visible = "shallow";
+      }
+    );
+  };
+
+  config = {
+    system.build.toplevelFor = forAllSystems (system: config.system.${system}.system.build.toplevel);
+  };
+
+  # uses extendModules to generate a type
+  meta.buildDocsInSandbox = false;
+}
