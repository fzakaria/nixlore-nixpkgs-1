From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/security: init lsm option
Date: Thu, 03 Apr 2025 20:47:33 +0000
Message-ID: <395855.patch.b8402295a4cb@nixpkgs.nixlore.dev>
In-Reply-To: <395855@nixpkgs.nixlore.dev>
References: <395855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395855/commits/b8402295a4cb2ce9faf688dc09bff94887373fe8
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/security/default.nix | 28 ++++++++++++++++++++++++++++
 2 files changed, 29 insertions(+)
 create mode 100644 nixos/modules/security/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0a23a0d0d653..00ffbcd6dfb1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -366,6 +366,7 @@
   ./security/auditd.nix
   ./security/ca.nix
   ./security/chromium-suid-sandbox.nix
+  ./security/default.nix
   ./security/dhparams.nix
   ./security/doas.nix
   ./security/duosec.nix
diff --git a/nixos/modules/security/default.nix b/nixos/modules/security/default.nix
new file mode 100644
index 000000000000..c8baad1a3dd9
--- /dev/null
+++ b/nixos/modules/security/default.nix
@@ -0,0 +1,28 @@
+{ config, lib, ... }:
+let
+  cfg = config.security;
+in
+{
+  options = {
+    security.lsm = lib.mkOption {
+      type = lib.types.uniq (lib.types.listOf lib.types.str);
+      default = [ ];
+      description = ''
+        A list of the LSMs to initialize in order.
+      '';
+    };
+  };
+
+  config = lib.mkIf (lib.lists.length cfg.lsm > 0) {
+    assertions = [
+      {
+        assertion = builtins.length (lib.filter (lib.hasPrefix "security=") config.boot.kernelParams) == 0;
+        message = "security parameter in boot.kernelParams cannot be used when security.lsm is used";
+      }
+    ];
+
+    boot.kernelParams = [
+      "lsm=${lib.concatStringsSep "," cfg.lsm}"
+    ];
+  };
+}
