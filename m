From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] nixos/tools: add system.rebuild.enableNg
Date: Tue, 10 Dec 2024 13:32:07 +0000
Message-ID: <363922.patch.ae6664cc5110@nixpkgs.nixlore.dev>
In-Reply-To: <363922@nixpkgs.nixlore.dev>
References: <363922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363922/commits/ae6664cc5110afc4aa214c1bd9013899f6324a07
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/tools.nix    | 17 ++++++++++++++++-
 pkgs/by-name/ni/nixos-rebuild-ng/README.md |  2 +-
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 2eb70e5211b6..63107fdeaa58 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -45,6 +45,10 @@ let
 
   nixos-install = pkgs.nixos-install.override { nix = config.nix.package; };
   nixos-rebuild = pkgs.nixos-rebuild.override { nix = config.nix.package; };
+  nixos-rebuild-ng = pkgs.nixos-rebuild-ng.override {
+    nix = config.nix.package;
+    withNgSuffix = false;
+  };
 
   defaultConfigTemplate = ''
     # Edit this configuration file to define what should be installed on
@@ -214,6 +218,13 @@ in
     '';
   };
 
+  options.system.rebuild.enableNg = lib.mkEnableOption "" // {
+    description = ''
+      Whether to use ‘nixos-rebuild-ng’ in place of ‘nixos-rebuild’, the
+      Python-based re-implementation of the original in Bash.
+    '';
+  };
+
   imports = let
     mkToolModule = { name, package ? pkgs.${name} }: { config, ... }: {
       options.system.tools.${name}.enable = lib.mkEnableOption "${name} script" // {
@@ -240,7 +251,11 @@ in
 
     # These may be used in auxiliary scripts (ie not part of toplevel), so they are defined unconditionally.
     system.build = {
-      inherit nixos-generate-config nixos-install nixos-rebuild;
+      inherit nixos-generate-config nixos-install;
+      nixos-rebuild =
+        if config.system.rebuild.enableNg
+          then nixos-rebuild-ng
+          else nixos-rebuild;
       nixos-option = lib.warn "Accessing nixos-option through `config.system.build` is deprecated, use `pkgs.nixos-option` instead." pkgs.nixos-option;
       nixos-enter = lib.warn "Accessing nixos-enter through `config.system.build` is deprecated, use `pkgs.nixos-enter` instead." pkgs.nixos-enter;
     };
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
index 41bfb43ba3c9..800234fe6dc7 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/README.md
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
@@ -105,7 +105,7 @@ ruff format .
   old `nixos-rebuild`)
 - [x] `_NIXOS_REBUILD_REEXEC`
 - [ ] Port `nixos-rebuild.passthru.tests`
-- [ ] Change module system to allow easier opt-in, like
+- [x] Change module system to allow easier opt-in, like
   `system.switch.enableNg` for `switch-to-configuration-ng`
 - [x] Improve documentation
 - [x] `nixos-rebuild repl`
