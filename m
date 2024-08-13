From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot-builder: Allow characters like before
Date: Tue, 13 Aug 2024 20:37:31 +0000
Message-ID: <334473.patch.05e1dd327a87@nixpkgs.nixlore.dev>
In-Reply-To: <334473@nixpkgs.nixlore.dev>
References: <334473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334473/commits/05e1dd327a87ef5e2bf4827d32b1792b74c355d9
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/activation/specialisation.nix      | 17 -------------
 .../systemd-boot/systemd-boot-builder.py      |  2 +-
 .../boot/loader/systemd-boot/systemd-boot.nix | 18 ++++++++++++++
 nixos/tests/nixos-rebuild-specialisations.nix | 12 ++++------
 nixos/tests/systemd-boot.nix                  | 24 ++++++++++++++-----
 5 files changed, 42 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/system/activation/specialisation.nix b/nixos/modules/system/activation/specialisation.nix
index fc348ad94c03..b0b5c85f9504 100644
--- a/nixos/modules/system/activation/specialisation.nix
+++ b/nixos/modules/system/activation/specialisation.nix
@@ -2,13 +2,9 @@
 
 let
   inherit (lib)
-    attrNames
     concatStringsSep
-    filter
-    length
     mapAttrs
     mapAttrsToList
-    match
     mkOption
     types
     ;
@@ -77,19 +73,6 @@ in
   };
 
   config = {
-    assertions = [(
-      let
-        invalidNames = filter (name: match "[[:alnum:]_]+" name == null) (attrNames config.specialisation);
-      in
-      {
-        assertion = length invalidNames == 0;
-        message = ''
-          Specialisation names can only contain alphanumeric characters and underscores
-          Invalid specialisation names: ${concatStringsSep ", " invalidNames}
-        '';
-      }
-    )];
-
     system.systemBuilderCommands = ''
       mkdir $out/specialisation
       ${concatStringsSep "\n"
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index c4324a8eae5b..af823d4db842 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -65,7 +65,7 @@ class Entry:
         # Matching nixos*-generation-$number*.conf
         rex_generation = re.compile(r"^nixos.*-generation-([0-9]+).*\.conf$")
         # Matching nixos*-generation-$number-specialisation-$specialisation_name*.conf
-        rex_specialisation = re.compile(r"^nixos.*-generation-([0-9]+)-specialisation-([a-zA-Z0-9_]+).*\.conf$")
+        rex_specialisation = re.compile(r"^nixos.*-generation-([0-9]+)-specialisation-(.+?)(\+\d(-\d)?)?\.conf$")
         profile = rex_profile.sub(r"\1", filename) if rex_profile.match(filename) else None
         specialisation = rex_specialisation.sub(r"\2", filename) if rex_specialisation.match(filename) else None
         try:
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index bd4dbe96ff3a..7ff2f2e22d32 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -382,6 +382,24 @@ in {
         assertion = cfg.installDeviceTree -> config.hardware.deviceTree.enable -> config.hardware.deviceTree.name != null;
         message = "Cannot install devicetree without 'config.hardware.deviceTree.enable' enabled and 'config.hardware.deviceTree.name' set";
       }
+      (let
+        invalidNames = filter (name: match ".*\\+[[:digit:]]+(-[[:digit:]]+)?$" name != null) (attrNames config.specialisation);
+      in {
+        assertion = length invalidNames == 0;
+        message = ''
+          Specialisation names may not end in valid boot counts when systemd-boot is enabled. See https://uapi-group.org/specifications/specs/boot_loader_specification/#boot-counting
+          Invalid specialisation names: ${concatStringsSep ", " invalidNames}
+        '';
+      })
+      (let
+        invalidNames = filter (name: match ".*\\+.*" name != null) (attrNames config.specialisation);
+      in {
+        assertion = cfg.bootCounting.enable -> length invalidNames == 0;
+        message = ''
+          Specialisation names may not contain '+' when boot counting is enabled, as systemd-boot does not behave correctly.
+          Invalid specialisation names: ${concatStringsSep ", " invalidNames}
+        '';
+      })
     ] ++ concatMap (filename: [
       {
         assertion = !(hasInfix "/" filename);
diff --git a/nixos/tests/nixos-rebuild-specialisations.nix b/nixos/tests/nixos-rebuild-specialisations.nix
index a5b916f7d7e9..33fd4a006008 100644
--- a/nixos/tests/nixos-rebuild-specialisations.nix
+++ b/nixos/tests/nixos-rebuild-specialisations.nix
@@ -78,11 +78,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
             <nixpkgs/nixos/modules/testing/test-instrumentation.nix>
           ];
 
-          boot.loader.grub = {
-            enable = true;
-            device = "/dev/vda";
-            forceInstall = true;
-          };
+          boot.loader.systemd-boot.enable = true;
 
           documentation.enable = false;
 
@@ -90,7 +86,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
             (pkgs.writeShellScriptBin "parent" "")
           ];
 
-          specialisation.foo-bar = {
+          specialisation."foo+3" = {
             inheritParentConfig = true;
 
             configuration = { ... }: { };
@@ -148,6 +144,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
           "/etc/nixos/configuration.nix",
       )
       with subtest("Make sure that invalid specialisation names are rejected"):
-          machine.fail("nixos-rebuild switch")
+          output = machine.fail("nixos-rebuild switch 2>&1")
+          print("output was: " + output)
+          assert "Specialisation names may not end in valid boot counts" in output
     '';
 })
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index a9f42900addd..90d1fbe49e2b 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -170,8 +170,12 @@ rec {
 
     nodes.machine = { pkgs, lib, ... }: {
       imports = [ common ];
-      specialisation.something.configuration = {
-        boot.loader.systemd-boot.sortKey = "something";
+      # The hyphen is important in this name. It tests that the
+      # regexes in systemd-boot-builder are not dropping parts of the
+      # specialisation name.
+      specialisation.some-thing.configuration = {
+        boot.loader.systemd-boot.sortKey = "some-thing";
+        boot.loader.systemd-boot.configurationLimit = 1;
 
         # Since qemu will dynamically create a devicetree blob when starting
         # up, it is not straight forward to create an export of that devicetree
@@ -193,18 +197,26 @@ rec {
       machine.wait_for_unit("multi-user.target")
 
       machine.succeed(
-          "test -e /boot/loader/entries/nixos-generation-1-specialisation-something.conf"
+          "test -e /boot/loader/entries/nixos-generation-1-specialisation-some-thing.conf"
       )
       machine.succeed(
-          "grep -q 'title NixOS (something)' /boot/loader/entries/nixos-generation-1-specialisation-something.conf"
+          "grep -q 'title NixOS (some-thing)' /boot/loader/entries/nixos-generation-1-specialisation-some-thing.conf"
       )
       machine.succeed(
-          "grep 'sort-key something' /boot/loader/entries/nixos-generation-1-specialisation-something.conf"
+          "grep 'sort-key some-thing' /boot/loader/entries/nixos-generation-1-specialisation-some-thing.conf"
       )
     '' + pkgs.lib.optionalString pkgs.stdenv.hostPlatform.isAarch64 ''
       machine.succeed(
-          "grep 'devicetree .*dummy' /boot/loader/entries/nixos-generation-1-specialisation-something.conf"
+          "grep 'devicetree .*dummy' /boot/loader/entries/nixos-generation-1-specialisation-some-thing.conf"
       )
+    '' + ''
+      with subtest("remove an old generation from the boot menu, including its specialisations"):
+          machine.succeed(
+              "nix-env -p /nix/var/nix/profiles/system --set /run/current-system/specialisation/some-thing",
+              "/nix/var/nix/profiles/system/bin/switch-to-configuration boot",
+              "! test -e /boot/loader/entries/nixos-generation-1.conf",
+              "! test -e /boot/loader/entries/nixos-generation-1-specialisation-some-thing.conf",
+          )
     '';
   };
 
