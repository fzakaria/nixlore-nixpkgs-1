From: "Robert Kovacsics" <robert.kovacsics@cambridgeconsultants.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-ld: Add nix-ld 32-bit variant
Date: Sat, 13 Jul 2024 22:39:40 +0000
Message-ID: <326948.patch.2c9b9ae88a3a@nixpkgs.nixlore.dev>
In-Reply-To: <326948@nixpkgs.nixlore.dev>
References: <326948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326948/commits/2c9b9ae88a3ac46066caa91a83552768d270a6e1
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have run `nix build .\#nix-ld.passthru.tests.nix-ld{,-32bit}` and
they work.

The new test (run on an x86_64-linux install, if that matters) shows
nix-ld-32bit working.
---
 .../manual/release-notes/rl-2205.section.md   |   2 +-
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/programs/nix-ld.nix             | 182 +++++++++++++-----
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/nix-ld-32bit.nix                  |  30 +++
 pkgs/by-name/ni/nix-ld/package.nix            |   2 +-
 6 files changed, 169 insertions(+), 50 deletions(-)
 create mode 100644 nixos/tests/nix-ld-32bit.nix

diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 486b5f542ff4..9a8193d17e4b 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -125,7 +125,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [nifi](https://nifi.apache.org), an easy to use, powerful, and reliable system to process and distribute data. Available as [services.nifi](#opt-services.nifi.enable).
 
-- [nix-ld](https://github.com/Mic92/nix-ld), Run unpatched dynamic binaries on NixOS. Available as [programs.nix-ld](#opt-programs.nix-ld.enable).
+- [nix-ld](https://github.com/Mic92/nix-ld), Run unpatched dynamic binaries on NixOS. Available as [programs.nix-ld](#opt-programs.nix-ld.systems).
 
 - [NNCP](http://www.nncpgo.org), NNCP (Node to Node copy) utilities and configuration, Available as [programs.nncp](#opt-programs.nncp.enable).
 
diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 6e0e1ef517b9..7e7cd37ca9fc 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -304,6 +304,8 @@
 
 - `programs.less.lessopen` is now null by default. To restore the previous behaviour, set it to `''|${lib.getExe' pkgs.lesspipe "lesspipe.sh"} %s''`.
 
+- `programs.nix-ld` is now `programs.nix-ld.${system}`, to allow 32-bit nix-ld, or `binfmt` nix-ld.
+
 - `hardware.pulseaudio` has been renamed to `services.pulseaudio`.  The deprecated option names will continue to work, but causes a warning.
 
 - `services.nextcloud` now uses systemd's credential mechanism to read in secret files. The `nextcloud-occ` wrapper script implements this using `systemd-run`, as such it now also requires root privileges or `$CREDENTIALS_DIRECTORY` set where running it as user `nextcloud` was enough previously.
diff --git a/nixos/modules/programs/nix-ld.nix b/nixos/modules/programs/nix-ld.nix
index e41742ac7e0d..31fc259c1693 100644
--- a/nixos/modules/programs/nix-ld.nix
+++ b/nixos/modules/programs/nix-ld.nix
@@ -5,62 +5,148 @@
   ...
 }:
 let
-  cfg = config.programs.nix-ld;
+  inherit (lib)
+    literalExpression
+    mergeAttrsList
+    mkEnableOption
+    mkOption
+    mkPackageOption
+    mkAliasOptionModule
+    types
+    ;
 
-  nix-ld-libraries = pkgs.buildEnv {
-    name = "ld-library-path";
-    pathsToLink = [ "/lib" ];
-    paths = map lib.getLib cfg.libraries;
-    # TODO make glibc here configurable?
-    postBuild = ''
-      ln -s ${pkgs.stdenv.cc.bintools.dynamicLinker} $out/share/nix-ld/lib/ld.so
-    '';
-    extraPrefix = "/share/nix-ld";
-    ignoreCollisions = true;
-  };
+  cfg = config.programs.nix-ld.systems;
+
+  share-path = system: "share/nix-ld-${system}";
+
+  nix-ld-libraries =
+    system: cfg:
+    cfg.pkgs.buildEnv {
+      name = "ld-library-path";
+      pathsToLink = [ "/lib" ];
+      paths = map lib.getLib cfg.libraries;
+      # TODO make glibc here configurable?
+      postBuild = ''
+        ln -s ${cfg.pkgs.stdenv.cc.bintools.dynamicLinker} $out/${share-path system}/lib/ld.so
+      '';
+      extraPrefix = "/${share-path system}";
+      ignoreCollisions = true;
+    };
 in
 {
   meta.maintainers = [ lib.maintainers.mic92 ];
-  options.programs.nix-ld = {
-    enable = lib.mkEnableOption ''nix-ld, Documentation: <https://github.com/nix-community/nix-ld>'';
-    package = lib.mkPackageOption pkgs "nix-ld" { };
-    libraries = lib.mkOption {
-      type = lib.types.listOf lib.types.package;
-      description = "Libraries that automatically become available to all programs. The default set includes common libraries.";
-      default = [ ];
-      defaultText = lib.literalExpression "baseLibraries derived from systemd and nix dependencies.";
-    };
-  };
 
-  config = lib.mkIf config.programs.nix-ld.enable {
-    environment.ldso = "${cfg.package}/libexec/nix-ld";
+  imports =
+    let
+      # For generating the documentation, we don't have access to the system,
+      # and it also reads better
+      system = pkgs.system or ''''${pkgs.system}'';
+    in
+    [
+      (mkAliasOptionModule
+        [ "programs" "nix-ld" "enable" ]
+        [ "programs" "nix-ld" "systems" system "enable" ]
+      )
+      (mkAliasOptionModule
+        [ "programs" "nix-ld" "package" ]
+        [ "programs" "nix-ld" "systems" system "package" ]
+      )
+      (mkAliasOptionModule
+        [ "programs" "nix-ld" "libraries" ]
+        [ "programs" "nix-ld" "systems" system "libraries" ]
+      )
+    ];
 
-    environment.systemPackages = [ nix-ld-libraries ];
+  options.programs.nix-ld.systems = mkOption {
+    default = { };
+    description = ''
+      Configure nix-ld for the given system. Documentation: <https://github.com/nix-community/nix-ld>
+    '';
+    type = types.attrsOf (
+      types.submodule (
+        { config, ... }:
+        {
+          options = {
+            # Since the submodule is by default `{}`, we can default `enable`
+            # to true
+            enable = mkEnableOption "nix-ld for the given system" // {
+              default = true;
+              example = false;
+            };
+            package = mkPackageOption config.pkgs "nix-ld" { };
 
-    environment.pathsToLink = [ "/share/nix-ld" ];
+            pkgs = mkOption {
+              type = types.pkgs;
+              default = pkgs;
+              defaultText = "pkgs";
+              description = "Package set to use";
+            };
 
-    environment.sessionVariables = {
-      NIX_LD = "/run/current-system/sw/share/nix-ld/lib/ld.so";
-      NIX_LD_LIBRARY_PATH = "/run/current-system/sw/share/nix-ld/lib";
-    };
+            ldso = mkOption {
+              type = types.str;
+              description = ''
+                Which runtime loader to override, either `ldso` or `ldso32`, see
+                `environment.ldso` and `environment.ldso32`.
+              '';
+              default = "ldso";
+            };
 
-    # We currently take all libraries from systemd and nix as the default.
-    # Is there a better list?
-    programs.nix-ld.libraries = with pkgs; [
-      zlib
-      zstd
-      stdenv.cc.cc
-      curl
-      openssl
-      attr
-      libssh
-      bzip2
-      libxml2
-      acl
-      libsodium
-      util-linux
-      xz
-      systemd
-    ];
+            libraries = mkOption {
+              type = types.listOf types.package;
+              description = ''
+                Libraries that automatically become available to all programs. The
+                default set includes common libraries.
+              '';
+              defaultText = literalExpression "baseLibraries derived from systemd and nix dependencies.";
+              # We currently take all libraries from systemd and nix as the default.
+              # Is there a better list?
+              default = [
+                config.pkgs.zlib
+                config.pkgs.zstd
+                config.pkgs.stdenv.cc.cc
+                config.pkgs.curl
+                config.pkgs.openssl
+                config.pkgs.attr
+                config.pkgs.libssh
+                config.pkgs.bzip2
+                config.pkgs.libxml2
+                config.pkgs.acl
+                config.pkgs.libsodium
+                config.pkgs.util-linux
+                config.pkgs.xz
+                config.pkgs.systemd
+              ];
+            };
+          };
+        }
+      )
+    );
   };
+
+  config =
+    let
+      systems = builtins.attrNames cfg;
+      forSystem = f: map (system: f system cfg.${system}) systems;
+      attrsForSystem = f: mergeAttrsList (forSystem f);
+    in
+    {
+      environment =
+        {
+          systemPackages = forSystem nix-ld-libraries;
+          pathsToLink = forSystem (system: cfg: "/${share-path system}");
+          variables = attrsForSystem (
+            system: cfg: {
+              "NIX_LD_${builtins.replaceStrings [ "-" ] [ "_" ] system}" =
+                "/run/current-system/sw/${share-path system}/lib/ld.so";
+              "NIX_LD_LIBRARY_PATH_${builtins.replaceStrings [ "-" ] [ "_" ] system}" =
+                "/run/current-system/sw/${share-path system}/lib";
+            }
+          );
+        }
+        // attrsForSystem (
+          system: cfg: {
+            ${cfg.ldso} = "${cfg.package}/libexec/nix-ld";
+          }
+        );
+    };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5f9ae823011f..87886eceeba5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -913,6 +913,7 @@ in
   nitter = handleTest ./nitter.nix { };
   nix-config = handleTest ./nix-config.nix { };
   nix-ld = runTest ./nix-ld.nix;
+  nix-ld-32bit = runTest ./nix-ld-32bit.nix;
   nix-misc = handleTest ./nix/misc.nix { };
   nix-upgrade = handleTest ./nix/upgrade.nix { inherit (pkgs) nixVersions; };
   nix-required-mounts = runTest ./nix-required-mounts;
diff --git a/nixos/tests/nix-ld-32bit.nix b/nixos/tests/nix-ld-32bit.nix
new file mode 100644
index 000000000000..266451adb849
--- /dev/null
+++ b/nixos/tests/nix-ld-32bit.nix
@@ -0,0 +1,30 @@
+{ ... }:
+{
+  name = "nix-ld-32bit";
+
+  nodes.machine = {
+    imports = [
+      (
+        { config, pkgs, ... }:
+        let
+          system = "i686-linux";
+          inherit (config.programs.nix-ld.systems.${system}) package;
+        in
+        {
+          programs.nix-ld.systems.i686-linux.ldso = "ldso32";
+          programs.nix-ld.systems.i686-linux.pkgs = pkgs.pkgsi686Linux;
+          environment.systemPackages = [
+            (pkgs.runCommand "patched-hello" { } ''
+              install -D -m755 ${pkgs.pkgsi686Linux.hello}/bin/hello $out/bin/hello
+              patchelf $out/bin/hello --set-interpreter $(cat ${package}/nix-support/ldpath)
+            '')
+          ];
+        }
+      )
+    ];
+  };
+  testScript = ''
+    start_all()
+    machine.succeed("hello")
+  '';
+}
diff --git a/pkgs/by-name/ni/nix-ld/package.nix b/pkgs/by-name/ni/nix-ld/package.nix
index c53db6681ff0..4e1a21f51db6 100644
--- a/pkgs/by-name/ni/nix-ld/package.nix
+++ b/pkgs/by-name/ni/nix-ld/package.nix
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage rec {
     EOF
   '';
 
-  passthru.tests = nixosTests.nix-ld;
+  passthru.tests = { inherit (nixosTests) nix-ld nix-ld-32bit; };
 
   meta = {
     description = "Run unpatched dynamic binaries on NixOS";
