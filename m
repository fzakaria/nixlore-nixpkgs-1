From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] apt: init module
Date: Sun, 26 Nov 2023 10:24:11 +0000
Message-ID: <270095.patch.969e382f45d2@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/969e382f45d2450dc3d2db971f20aece750d3fe4
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/apt.nix | 71 ++++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 nixos/modules/programs/apt.nix

diff --git a/nixos/modules/programs/apt.nix b/nixos/modules/programs/apt.nix
new file mode 100644
index 000000000000..ebd491732d40
--- /dev/null
+++ b/nixos/modules/programs/apt.nix
@@ -0,0 +1,71 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.apt;
+in
+
+{
+  meta.maintainers = [ maintainers.MakiseKurisu ];
+
+  ###### interface
+  options.programs.apt = {
+    enable = mkEnableOption (mdDoc ''
+      Whether to enable {command}`apt`, the package manager for Debian-based systems.
+
+      Please be aware that this option **DOES NOT** enable {command}`apt` as a
+      package manager on NixOS. It is mainly to allow programs to use {command}`apt`
+      to work on Debian-based root file systems.
+    '');
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.apt;
+      defaultText = literalExpression "pkgs.apt";
+      description = mdDoc ''
+        {command}`apt` package to use.
+      '';
+    };
+
+    keyringPackages = mkOption {
+      type = with types; listOf package;
+      default = with pkgs; [
+          debian-archive-keyring
+      ];
+      defaultText = literalExpression ''
+        with pkgs; [
+          debian-archive-keyring
+        ];
+      '';
+      description = mdDoc ''
+        Archive keyring packages for {command}`apt`.
+
+        Packages specified here will have its `/etc/apt/trusted.gpg.d` content symbolic
+        linked in the rootfs, so {command}`apt` could use them to verify the archive
+        content.
+      '';
+    };
+  };
+
+  ###### implementation
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    users.users._apt = {
+      isSystemUser = true;
+      group = "nogroup";
+    };
+    environment.etc =
+      let
+        trusted = pkgs: map (p: "${getBin p}/etc/apt/trusted.gpg.d") pkgs;
+        buildEtc = p: attrsets.concatMapAttrs (n: v: {
+          "apt/trusted.gpg.d/${n}" = {
+            source = "${p}/${n}";
+          };
+        }) (builtins.readDir p);
+        buildEtcForEach = t: map buildEtc t;
+        keyrings = pkgs: attrsets.mergeAttrsList (buildEtcForEach (trusted pkgs));
+      in
+      keyrings cfg.keyringPackages;
+  };
+}
