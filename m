From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Sun, 12 Jan 2025 14:30:29 +0000
Message-ID: <373201.patch.2fc8514aeddf@nixpkgs.nixlore.dev>
In-Reply-To: <373201@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201/commits/2fc8514aeddf9858040ade269193bd85323bda62
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves the options under `nixpkgs.flake` to `nixpkgs` and
generalises them to work with systems built without flakes.

Specifically, nixpkgs.source now allows to pin the version of nixpkgs
used by nixos-rebuild to build the system, even without flakes.
---
 flake.nix                                     |   2 +-
 .../manual/release-notes/rl-2405.section.md   |   2 +-
 nixos/modules/misc/nixpkgs-flake.nix          | 112 ---------------
 nixos/modules/misc/nixpkgs-pin.nix            | 133 ++++++++++++++++++
 nixos/modules/module-list.nix                 |   2 +-
 5 files changed, 136 insertions(+), 115 deletions(-)
 delete mode 100644 nixos/modules/misc/nixpkgs-flake.nix
 create mode 100644 nixos/modules/misc/nixpkgs-pin.nix

diff --git a/flake.nix b/flake.nix
index 8510ce7e69bd..25d3f1dd3323 100644
--- a/flake.nix
+++ b/flake.nix
@@ -71,7 +71,7 @@
                 # See: failed attempt to make pkgs.path not copy when using flakes:
                 # https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1023287913
                 ({ config, pkgs, lib, ... }: {
-                  config.nixpkgs.flake.source = self.outPath;
+                  config.nixpkgs.source = self.outPath;
                 })
               ];
             } // builtins.removeAttrs args [ "modules" ]
diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index aee8b8072799..903e8cc5711a 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -24,7 +24,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 
   This may be undesirable if Nix commands are not going to be run on the built system since it adds nixpkgs to the system closure. For such closure-size-constrained non-interactive systems, this setting should be disabled.
 
-  To disable it, set [nixpkgs.flake.setNixPath](#opt-nixpkgs.flake.setNixPath) and [nixpkgs.flake.setFlakeRegistry](#opt-nixpkgs.flake.setFlakeRegistry) to false.
+  To disable it, set `nixpkgs.flake.setNixPath` and `nixpkgs.flake.setFlakeRegistry` to false.
 
 - NixOS AMIs are now uploaded regularly to a new AWS Account.
   Instructions on how to use them can be found on <https://nixos.github.io/amis>.
diff --git a/nixos/modules/misc/nixpkgs-flake.nix b/nixos/modules/misc/nixpkgs-flake.nix
deleted file mode 100644
index 912f7a11fa36..000000000000
--- a/nixos/modules/misc/nixpkgs-flake.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  config,
-  options,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.nixpkgs.flake;
-in
-{
-  options.nixpkgs.flake = {
-    source = lib.mkOption {
-      # In newer Nix versions, particularly with lazy trees, outPath of
-      # flakes becomes a Nix-language path object. We deliberately allow this
-      # to gracefully come through the interface in discussion with @roberth.
-      #
-      # See: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1460292639
-      type = lib.types.nullOr (lib.types.either lib.types.str lib.types.path);
-
-      default = null;
-      defaultText = "if (using nixpkgsFlake.lib.nixosSystem) then self.outPath else null";
-
-      example = ''builtins.fetchTarball { name = "source"; sha256 = "${lib.fakeHash}"; url = "https://github.com/nixos/nixpkgs/archive/somecommit.tar.gz"; }'';
-
-      description = ''
-        The path to the nixpkgs sources used to build the system. This is automatically set up to be
-        the store path of the nixpkgs flake used to build the system if using
-        `nixpkgs.lib.nixosSystem`, and is otherwise null by default.
-
-        This can also be optionally set if the NixOS system is not built with a flake but still uses
-        pinned sources: set this to the store path for the nixpkgs sources used to build the system,
-        as may be obtained by `builtins.fetchTarball`, for example.
-
-        Note: the name of the store path must be "source" due to
-        <https://github.com/NixOS/nix/issues/7075>.
-      '';
-    };
-
-    setNixPath = lib.mkOption {
-      type = lib.types.bool;
-
-      default = cfg.source != null;
-      defaultText = "config.nixpkgs.flake.source != null";
-
-      description = ''
-        Whether to set {env}`NIX_PATH` to include `nixpkgs=flake:nixpkgs` such that `<nixpkgs>`
-        lookups receive the version of nixpkgs that the system was built with, in concert with
-        {option}`nixpkgs.flake.setFlakeRegistry`.
-
-        This is on by default for NixOS configurations built with flakes.
-
-        This makes {command}`nix-build '<nixpkgs>' -A hello` work out of the box on flake systems.
-
-        Note that this option makes the NixOS closure depend on the nixpkgs sources, which may add
-        undesired closure size if the system will not have any nix commands run on it.
-      '';
-    };
-
-    setFlakeRegistry = lib.mkOption {
-      type = lib.types.bool;
-
-      default = cfg.source != null;
-      defaultText = "config.nixpkgs.flake.source != null";
-
-      description = ''
-        Whether to pin nixpkgs in the system-wide flake registry (`/etc/nix/registry.json`) to the
-        store path of the sources of nixpkgs used to build the NixOS system.
-
-        This is on by default for NixOS configurations built with flakes.
-
-        This option makes {command}`nix run nixpkgs#hello` reuse dependencies from the system, avoid
-        refetching nixpkgs, and have a consistent result every time.
-
-        Note that this option makes the NixOS closure depend on the nixpkgs sources, which may add
-        undesired closure size if the system will not have any nix commands run on it.
-      '';
-    };
-  };
-
-  config = lib.mkIf (cfg.source != null) (
-    lib.mkMerge [
-      {
-        assertions = [
-          {
-            assertion = cfg.setNixPath -> cfg.setFlakeRegistry;
-            message = ''
-              Setting `nixpkgs.flake.setNixPath` requires that `nixpkgs.flake.setFlakeRegistry` also
-              be set, since it is implemented in terms of indirection through the flake registry.
-            '';
-          }
-        ];
-      }
-      (lib.mkIf cfg.setFlakeRegistry {
-        nix.registry.nixpkgs.to = lib.mkDefault {
-          type = "path";
-          path = cfg.source;
-        };
-      })
-      (lib.mkIf cfg.setNixPath {
-        # N.B. This does not include nixos-config in NIX_PATH unlike modules/config/nix-channel.nix
-        # because we would need some kind of evil shim taking the *calling* flake's self path,
-        # perhaps, to ever make that work (in order to know where the Nix expr for the system came
-        # from and how to call it).
-        nix.nixPath = lib.mkDefault (
-          [ "nixpkgs=flake:nixpkgs" ]
-          ++ lib.optional config.nix.channel.enable "/nix/var/nix/profiles/per-user/root/channels"
-        );
-      })
-    ]
-  );
-}
diff --git a/nixos/modules/misc/nixpkgs-pin.nix b/nixos/modules/misc/nixpkgs-pin.nix
new file mode 100644
index 000000000000..de29977fe859
--- /dev/null
+++ b/nixos/modules/misc/nixpkgs-pin.nix
@@ -0,0 +1,133 @@
+{
+  config,
+  options,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.nixpkgs;
+  usingFlakes = lib ? nixosSystem;
+in
+{
+
+  imports = [
+    (lib.mkRenamedOptionModule [ "nixpkgs" "flake" "source" ] [ "nixpkgs" "source" ])
+    (lib.mkRenamedOptionModule [ "nixpkgs" "flake" "setNixPath" ] [ "nixpkgs" "setNixPath" ])
+    (lib.mkRenamedOptionModule
+      [ "nixpkgs" "flake" "setFlakeRegistry" ]
+      [ "nixpkgs" "setFlakeRegistry" ]
+    )
+  ];
+
+  options.nixpkgs = {
+    source = lib.mkOption {
+      # In newer Nix versions, particularly with lazy trees, outPath of
+      # flakes becomes a Nix-language path object. We deliberately allow this
+      # to gracefully come through the interface in discussion with @roberth.
+      #
+      # See: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1460292639
+      type = lib.types.nullOr (lib.types.either lib.types.str lib.types.path);
+
+      default = null;
+      defaultText = ''if (using nixpkgsFlake.lib.nixosSystem) then self.outPath else "<nixpkgs>"'';
+
+      example = ''builtins.fetchTarball { name = "source"; sha256 = "${lib.fakeHash}"; url = "https://github.com/nixos/nixpkgs/archive/somecommit.tar.gz"; }'';
+
+      description = ''
+        If set, the path to the Nixpkgs sources that will be used by the
+        `nixos-rebuild` tool to build the NixOS system, otherwise the default
+        is to use `nixpkgs` from the {env}`NIX_PATH`.
+
+        When using flakes, this is automatically set up to be the store path of
+        the nixpkgs flake used to build the system if using
+        `nixpkgs.lib.nixosSystem`, and is otherwise null by default.
+
+        ::: {.note}
+        The name of the store path must be "source" due to
+        <https://github.com/NixOS/nix/issues/7075>.
+        :::
+      '';
+    };
+
+    setNixPath = lib.mkOption {
+      type = lib.types.bool;
+
+      default = cfg.source != null;
+      defaultText = "config.nixpkgs.source != null";
+
+      description = ''
+        Whether to set {env}`NIX_PATH` so that `<nixpkgs>` lookups receive the
+        version of Nixpkgs that the system was built with, meaning the value of
+        {option}`nixpkgs.source`.
+
+        This makes, for example, {command}`nix-build '<nixpkgs>' -A hello` work
+        out of the box on systems built with flakes or with `nix-channel`
+        disabled.
+
+        When using flakes this option is on by default and will add
+        `nixpkgs=flake:nixpkgs` to the {env}`NIX_PATH`, in concert with
+        {option}`nixpkgs.setFlakeRegistry`.
+
+        Note that this option makes the NixOS closure depend on the nixpkgs
+        sources, which may add undesired closure size if the system will not
+        have any nix commands run on it.
+      '';
+    };
+
+    setFlakeRegistry = lib.mkOption {
+      type = lib.types.bool;
+
+      default = usingFlakes && cfg.source != null;
+      defaultText = "config.nixpkgs.source != null";
+
+      description = ''
+        Whether to pin nixpkgs in the system-wide flake registry (`/etc/nix/registry.json`) to the
+        store path of the sources of nixpkgs used to build the NixOS system.
+
+        This is on by default for NixOS configurations built with flakes.
+
+        This option makes {command}`nix run nixpkgs#hello` reuse dependencies from the system, avoid
+        refetching nixpkgs, and have a consistent result every time.
+
+        Note that this option makes the NixOS closure depend on the nixpkgs sources, which may add
+        undesired closure size if the system will not have any nix commands run on it.
+      '';
+    };
+  };
+
+  config = lib.mkIf (cfg.source != null) (
+    lib.mkMerge [
+      {
+        assertions = [
+          {
+            assertion = (usingFlakes && cfg.setNixPath) -> cfg.setFlakeRegistry;
+            message = ''
+              Setting `nixpkgs.setNixPath` requires that `nixpkgs.setFlakeRegistry` also
+              be set, since it is implemented in terms of indirection through the flake registry.
+            '';
+          }
+        ];
+      }
+      (lib.mkIf cfg.setFlakeRegistry {
+        nix.registry.nixpkgs.to = lib.mkDefault {
+          type = "path";
+          path = cfg.source;
+        };
+      })
+      (lib.mkIf cfg.setNixPath {
+        # N.B. This does not include nixos-config in NIX_PATH unlike modules/config/nix-channel.nix
+        # because we would need some kind of evil shim taking the *calling* flake's self path,
+        # perhaps, to ever make that work (in order to know where the Nix expr for the system came
+        # from and how to call it).
+        nix.nixPath = lib.mkDefault (
+          lib.optional (!usingFlakes) "nixpkgs=${cfg.source}"
+          ++ lib.optional usingFlakes "nixpkgs=flake:nixpkgs"
+          ++ lib.optional (
+            usingFlakes && config.nix.channel.enable
+          ) "/nix/var/nix/profiles/per-user/root/channels"
+        );
+      })
+    ]
+  );
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7364d8c598db..ca08a74b786b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -140,7 +140,7 @@
   ./misc/meta.nix
   ./misc/nixops-autoluks.nix
   ./misc/nixpkgs.nix
-  ./misc/nixpkgs-flake.nix
+  ./misc/nixpkgs-pin.nix
   ./misc/passthru.nix
   ./misc/version.nix
   ./misc/wordlist.nix
