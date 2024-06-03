From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd/boot: Convert sleep.extraConfig to freeform type (RFC42)
Date: Mon, 03 Jun 2024 09:10:15 +0000
Message-ID: <316842.patch.c28319bdf5ef@nixpkgs.nixlore.dev>
In-Reply-To: <316842@nixpkgs.nixlore.dev>
References: <316842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316842/commits/c28319bdf5ef840302a18c32b17fd931e63012ce
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2411.section.md   |  2 ++
 nixos/modules/system/boot/systemd.nix         | 19 +++++++++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 28264b0b3429..beccb36e198e 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -46,3 +46,5 @@
 - To facilitate dependency injection, the `imgui` package now builds a static archive using vcpkg' CMake rules.
   The derivation now installs "impl" headers selectively instead of by a wildcard.
   Use `imgui.src` if you just want to access the unpacked sources.
+
+- The option `systemd.sleep.extraConfig` is now deprecated and converted to the freeform type option named `systemd.sleep.settings` according to RFC42.
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index c82924763d5e..5c24652feee9 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -348,7 +348,26 @@ in
       description = ''
         Extra config options for systemd sleep state logic.
         See {manpage}`sleep.conf.d(5)` man page for available options.
+
+        **Note**: Please pass structured settings via {option}`sleep.settings`
+        instead, this option will get deprecated in the future.
+      '';
+    };
+
+    sleep.settings = mkOption {
+      type = types.submodule {
+        freeformType = format.type;
+      };
+      default = {};
+      example = literalExpression ''
+        {
+          HibernateDelaySec = "1h";
+        }
       '';
+      description = lib.mdDoc ''
+        Extra config options for systemd sleep state logic.
+        See {manpage}`sleep.conf.d(5)` man page for available options.
+      ''  ;
     };
 
     additionalUpstreamSystemUnits = mkOption {
