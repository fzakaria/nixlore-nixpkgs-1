From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] Update structure for repo to match nixpkgs structure, wire up services and other infrastructure so that module imports work properly.
Date: Mon, 05 Aug 2024 04:06:52 +0000
Message-ID: <332392.patch.03514babf58b@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/03514babf58bd966bdb66c4f8a9b6da2649c02c1
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 Makefile                                      |  4 +-
 flake.nix                                     |  4 +-
 packages/image/format/netboot.nix             | 33 ----------
 packages/iso.nix                              | 60 -------------------
 packages/netboot.nix                          | 46 --------------
 packages/openmesh-core/default.nix            | 39 ------------
 packages/xnode-admin/default.nix              | 35 -----------
 repo/modules/module-list.nix                  |  1 +
 .../modules/services/openmesh/xnode/admin.nix | 56 +++++++++++++++++
 repo/pkgs/openmesh/core/default.nix           | 39 ++++++++++++
 repo/pkgs/openmesh/xnode/admin/default.nix    | 31 ++++++++++
 services/xnode-admin.nix                      | 48 ---------------
 systems/custom-formats/netboot.nix            | 33 ++++++++++
 systems/iso.nix                               | 60 +++++++++++++++++++
 systems/netboot.nix                           | 54 +++++++++++++++++
 15 files changed, 278 insertions(+), 265 deletions(-)
 delete mode 100644 packages/image/format/netboot.nix
 delete mode 100644 packages/iso.nix
 delete mode 100644 packages/netboot.nix
 delete mode 100644 packages/openmesh-core/default.nix
 delete mode 100644 packages/xnode-admin/default.nix
 create mode 100644 repo/modules/module-list.nix
 create mode 100644 repo/modules/services/openmesh/xnode/admin.nix
 create mode 100644 repo/pkgs/openmesh/core/default.nix
 create mode 100644 repo/pkgs/openmesh/xnode/admin/default.nix
 delete mode 100644 services/xnode-admin.nix
 create mode 100644 systems/custom-formats/netboot.nix
 create mode 100644 systems/iso.nix
 create mode 100644 systems/netboot.nix

diff --git a/Makefile b/Makefile
index 0187d6da93e7..6809040577e3 100644
--- a/Makefile
+++ b/Makefile
@@ -7,7 +7,7 @@ clean:
 	rm -rf result
 
 iso:
-	nix build --extra-experimental-features nix-command --extra-experimental-features flakes -L --print-out-paths '.#iso'
+	nix build --extra-experimental-features nix-command --extra-experimental-features flakes -L --print-out-paths --show-trace '.#iso'
 
 netboot:
-	nix build --extra-experimental-features nix-command --extra-experimental-features flakes -L --print-out-paths '.#netboot'
+	nix build --extra-experimental-features nix-command --extra-experimental-features flakes -L --print-out-paths --show-trace '.#netboot'
diff --git a/flake.nix b/flake.nix
index 3043c7d83300..d80800b83295 100644
--- a/flake.nix
+++ b/flake.nix
@@ -13,8 +13,8 @@
     {
       packages = {
         x86_64-linux = {
-          iso = import ./packages/iso.nix flakeContext;
-          netboot = import ./packages/netboot.nix flakeContext;
+          iso = import ./systems/iso.nix flakeContext;
+          netboot = import ./systems/netboot.nix flakeContext;
         };
       };
     };
diff --git a/packages/image/format/netboot.nix b/packages/image/format/netboot.nix
deleted file mode 100644
index 352407e1631d..000000000000
--- a/packages/image/format/netboot.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{modulesPath, pkgs, config, ... }: {
-
-  imports = [
-    "${toString modulesPath}/installer/netboot/netboot-minimal.nix"
-  ];
-
-  system.build = rec {
-    image = pkgs.runCommand "image" { buildInputs = [ pkgs.nukeReferences ]; } ''
-      mkdir $out
-      cp ${config.system.build.kernel}/${config.system.boot.loader.kernelFile} $out/kernel
-      cp ${config.system.build.netbootRamdisk}/initrd $out/initrd
-      cp ${config.system.build.ipxe_script} $out/ipxe
-      echo "init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams}" > $out/cmdline
-
-      nuke-refs $out/kernel
-    '';
-
-    ipxe_script = pkgs.writeTextFile {
-      executable = false;
-      name = "ipxe";
-      text = ''
-        #!ipxe
-        # TODO: MAKE CONFIGURABLE WITH iPXE VARS for CHAINLOAD
-        kernel http://127.0.0.1:8000/kernel initrd=initrd init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams}
-        initrd http://127.0.0.1:8000/initrd
-        boot
-      '';
-    };
-
-  };
-
-  formatAttr = "image";
-}
diff --git a/packages/iso.nix b/packages/iso.nix
deleted file mode 100644
index 6ab03280626a..000000000000
--- a/packages/iso.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ inputs, ... }@flakeContext:
-let
-  isoModule = { config, lib, pkgs, ... }: {
-    config = {
-      documentation = {
-        nixos = {
-          enable = false;
-        };
-        doc = {
-          enable = false;
-        };
-      };
-      services = {
-        getty = {
-          greetingLine = ''<<< Welcome to Openmesh Xnode/OS ${config.system.nixos.label} (\m) - \l >>>'';
-        };
-      };
-      boot = {
-        loader = {
-          timeout = lib.mkForce 1;
-          grub = {
-            timeoutStyle = lib.mkForce "countdown";
-          };
-        };
-      };
-      isoImage = {
-        forceTextMode = true;
-        makeBiosBootable = true;
-        makeEfiBootable = true;
-        makeUsbBootable = true;
-      };
-      environment = {
-        systemPackages = with pkgs; [
-          prometheus
-          grafana
-          (callPackage ./xnode-admin {})
-#          (callPackage ./openmesh-core {})
-        ];
-      };
-      networking = {
-        hostName = "xnode";
-      };
-      users = {
-        users = {
-          "xnode" = {
-            isNormalUser = true;
-            password = "xnode";
-          };
-        };
-      };
-    };
-  };
-in
-inputs.nixos-generators.nixosGenerate {
-  system = "x86_64-linux";
-  format = "iso";
-  modules = [
-    isoModule
-  ];
-}
diff --git a/packages/netboot.nix b/packages/netboot.nix
deleted file mode 100644
index 3e795c4f5a14..000000000000
--- a/packages/netboot.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ inputs, ... }@flakeContext:
-let
-  netboot = { config, lib, pkgs, ... }: {
-    config = {
-      documentation = {
-        nixos = {
-          enable = false;
-        };
-        doc = {
-          enable = false;
-        };
-      };
-      services = {
-        getty = {
-          greetingLine = ''<<< Welcome to Openmesh Xnode/OS ${config.system.nixos.label} (\m) - \l >>>'';
-        };
-      };
-      environment = {
-        systemPackages = [
-          pkgs.nyancat
-          (pkgs.callPackage ./xnode-admin {})
-#          (pkgs.callPackage ./openmesh-core {})
-        ];
-      };
-      networking = {
-        hostName = "xnode";
-      };
-      users = {
-        users = {
-          xnode = {
-            isNormalUser = true;
-            password = "xnode";
-          };
-        };
-      };
-    };
-  };
-in
-inputs.nixos-generators.nixosGenerate {
-  system = "x86_64-linux";
-  customFormats = { "netboot" = import ./image/format/netboot.nix; };
-  format = "netboot";
-  modules = [
-    netboot
-  ];
-}
diff --git a/packages/openmesh-core/default.nix b/packages/openmesh-core/default.nix
deleted file mode 100644
index 3bddcfd2b94c..000000000000
--- a/packages/openmesh-core/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ 
-  pkgs
-, lib ? pkgs.lib
-, stdenv ? pkgs.stdenv
-}:
-
-pkgs.buildGoModule rec {
-  pname = "openmesh-core";
-  version = "0.0.0";
-
-  src = pkgs.fetchFromGitHub {
-    owner = "Openmesh-Network";
-    repo = "core";
-    rev = "55a5e37ef2b750b1b775aff3200c3fc001b163a8";
-    sha256 = "1wjmpjrvv4k0c8pjgyacyr1gfr08q1ff1m1hcmnm35z2akz7n5rx"; # Unfinished commit
-  };
-    
-  #vendorHash = lib.fakeHash;
-  vendorHash = "sha256-DlbPQgYo/pjTAbI1Fxi7atPxRUtWu5rF2tRtCP/XYTs=";
-  doCheck = false;
-  outputs = [ "out" "core" ];
-
-    # Move binaries to separate outputs and symlink them back to $out
-  postInstall = lib.concatStringsSep "\n" (
-    builtins.map (bin: "mkdir -p \$${bin}/bin && mv $out/bin/${bin} \$${bin}/bin/ && ln -s \$${bin}/bin/${bin} $out/bin/ && 
-    cp -r cbft-home $out/bin/cbft-home && cp config.yml $out/bin/config.yml && [cometbft init cmd]"
-    ) [ "core" ]
-  );
-
-
-  tags = [ "xnode" "openmesh" ];
-
-  meta = with lib; {
-    homepage = "https://openmesh.network/";
-    description = "Implementation of an Openmesh Network node";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ harrys522 ];
-  };
-}
diff --git a/packages/xnode-admin/default.nix b/packages/xnode-admin/default.nix
deleted file mode 100644
index 530a94a02f12..000000000000
--- a/packages/xnode-admin/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ pkgs 
-, lib ? lib
-, stdenv ? stdenv
-, fetchFromGitHub ? fetchFromGitHub
-, python3Packages ? pkgs.python3Packages
-}:
-
-python3Packages.buildPythonPackage rec {
-  pname = "xnode-admin";
-  version = "0.0.0";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "Openmesh-Network";
-    repo = pname;
-    rev = "96ee992e5f2cc95672964d7f5a55168549e501d4";
-    sha256 = "0p11b039vfn9696zrnl1hl6hrm60mpkhg76jrwk57rg29vy1lcfv";
-  };
-  nativeBuildInputs = [
-    python3Packages.hatchling
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    gitpython
-    psutil
-    requests
-  ];
-
-  meta = with lib; {
-      homepage = "https://openmesh.network/";
-      description = "Agent service for Xnode reconfiguration and management";
-      #license = with licenses; [ x ];
-      maintainers = with maintainers; [ harrys522 ];
-    };
-}
diff --git a/repo/modules/module-list.nix b/repo/modules/module-list.nix
new file mode 100644
index 000000000000..4bf1fdd3fa80
--- /dev/null
+++ b/repo/modules/module-list.nix
@@ -0,0 +1 @@
+./services/xnode/admin.nix
diff --git a/repo/modules/services/openmesh/xnode/admin.nix b/repo/modules/services/openmesh/xnode/admin.nix
new file mode 100644
index 000000000000..5cd8abbd11c5
--- /dev/null
+++ b/repo/modules/services/openmesh/xnode/admin.nix
@@ -0,0 +1,56 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.openmesh.xnode.admin;
+  package = cfg.package;
+in 
+{
+  meta.maintainers = with maintainers; [ harrys522 ];
+
+  options.services.openmesh.xnode.admin = {
+    enable = mkEnableOption "Management service for Xnode";
+
+    localDir = mkOption {
+      type = types.str;
+      default = "/xnode/config.nix";
+      description = "Local repository for nix configurations, typically a cloned git repository.";
+    };
+
+    package = mkOption {
+      type = types.package;
+      default = (pkgs.callPackage ../../../../pkgs/openmesh/xnode/admin {});
+      description = "Specify xnode-admin package to use";
+    };
+
+    remoteDir = mkOption {
+      type = types.str;
+      default = "openmesh.network/xnode/";
+      description = "The remote repository to pull down a configuration from.";
+    };
+
+    searchInterval = mkOption {
+      type = types.int;
+      default = 120;
+      description = "Number of seconds between fetching for changes to configuration.";
+    };
+
+    serviceConfig = {
+      DynamicUser = true;
+      Restart = "always";
+      ExecStart = "${package}/src/nix_rebuilder.py \
+                  ${localDir} ${remoteDir} ${searchInterval}         
+                  ";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+#    systemd.services.openmesh-xnode-admin = {
+#      serviceConfig = cfg.serviceConfig
+#    }
+
+  };
+}
diff --git a/repo/pkgs/openmesh/core/default.nix b/repo/pkgs/openmesh/core/default.nix
new file mode 100644
index 000000000000..3bddcfd2b94c
--- /dev/null
+++ b/repo/pkgs/openmesh/core/default.nix
@@ -0,0 +1,39 @@
+{ 
+  pkgs
+, lib ? pkgs.lib
+, stdenv ? pkgs.stdenv
+}:
+
+pkgs.buildGoModule rec {
+  pname = "openmesh-core";
+  version = "0.0.0";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "Openmesh-Network";
+    repo = "core";
+    rev = "55a5e37ef2b750b1b775aff3200c3fc001b163a8";
+    sha256 = "1wjmpjrvv4k0c8pjgyacyr1gfr08q1ff1m1hcmnm35z2akz7n5rx"; # Unfinished commit
+  };
+    
+  #vendorHash = lib.fakeHash;
+  vendorHash = "sha256-DlbPQgYo/pjTAbI1Fxi7atPxRUtWu5rF2tRtCP/XYTs=";
+  doCheck = false;
+  outputs = [ "out" "core" ];
+
+    # Move binaries to separate outputs and symlink them back to $out
+  postInstall = lib.concatStringsSep "\n" (
+    builtins.map (bin: "mkdir -p \$${bin}/bin && mv $out/bin/${bin} \$${bin}/bin/ && ln -s \$${bin}/bin/${bin} $out/bin/ && 
+    cp -r cbft-home $out/bin/cbft-home && cp config.yml $out/bin/config.yml && [cometbft init cmd]"
+    ) [ "core" ]
+  );
+
+
+  tags = [ "xnode" "openmesh" ];
+
+  meta = with lib; {
+    homepage = "https://openmesh.network/";
+    description = "Implementation of an Openmesh Network node";
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ harrys522 ];
+  };
+}
diff --git a/repo/pkgs/openmesh/xnode/admin/default.nix b/repo/pkgs/openmesh/xnode/admin/default.nix
new file mode 100644
index 000000000000..c6371200d259
--- /dev/null
+++ b/repo/pkgs/openmesh/xnode/admin/default.nix
@@ -0,0 +1,31 @@
+{ pkgs, lib, ... }:
+
+pkgs.python3Packages.buildPythonPackage rec {
+  pname = "xnode-admin";
+  version = "0.0.0";
+  format = "pyproject";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "Openmesh-Network";
+    repo = pname;
+    rev = "96ee992e5f2cc95672964d7f5a55168549e501d4";
+    sha256 = "0p11b039vfn9696zrnl1hl6hrm60mpkhg76jrwk57rg29vy1lcfv";
+  };
+
+  nativeBuildInputs = [
+    pkgs.python3Packages.hatchling
+  ];
+
+  propagatedBuildInputs = with pkgs.python3Packages; [
+    gitpython
+    psutil
+    requests
+  ];
+
+  meta = with lib; {
+      homepage = "https://openmesh.network/";
+      description = "Agent service for Xnode reconfiguration and management";
+      #license = with licenses; [ x ];
+      maintainers = with maintainers; [ harrys522 ];
+    };
+}
diff --git a/services/xnode-admin.nix b/services/xnode-admin.nix
deleted file mode 100644
index b5a4a2223aba..000000000000
--- a/services/xnode-admin.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.xnode-admin;
-  package = cfg.package;
-
-in 
-{
-  meta.maintainers = with maintainers; [ harrys522 ];
-
-  options.services.xnode-admin = {
-    enable = mkEnableOption "Management service for Xnode";
-
-    localDir = mkOption {
-      type = types.str;
-      default = "/xnode/config.nix";
-      description = "Local repository for nix configurations, typically a cloned git repository.";
-    };
-
-    package = mkOption {
-      type = types.package;
-      default = pkgs.xnode.pkgs.xnode-admin;
-      description = "Specify xnode-admin package to use";
-    };
-
-    remoteDir = mkOption {
-      type = types.str;
-      default = "openmesh.network/xnode/";
-      description = "The remote repository to pull down a configuration from.";
-    };
-
-    searchInterval = mkOption {
-      type = types.int;
-      default = 120;
-      description = "Number of seconds between fetching for changes to configuration.";
-    };
-
-    serviceConfig = {
-      DynamicUser = true;
-      Restart = "always";
-      ExecStart = "${package}/src/nix_rebuilder.py \
-                  ${localDir} ${remoteDir} ${searchInterval}         
-                  ";
-    };
-  };
-}
\ No newline at end of file
diff --git a/systems/custom-formats/netboot.nix b/systems/custom-formats/netboot.nix
new file mode 100644
index 000000000000..352407e1631d
--- /dev/null
+++ b/systems/custom-formats/netboot.nix
@@ -0,0 +1,33 @@
+{modulesPath, pkgs, config, ... }: {
+
+  imports = [
+    "${toString modulesPath}/installer/netboot/netboot-minimal.nix"
+  ];
+
+  system.build = rec {
+    image = pkgs.runCommand "image" { buildInputs = [ pkgs.nukeReferences ]; } ''
+      mkdir $out
+      cp ${config.system.build.kernel}/${config.system.boot.loader.kernelFile} $out/kernel
+      cp ${config.system.build.netbootRamdisk}/initrd $out/initrd
+      cp ${config.system.build.ipxe_script} $out/ipxe
+      echo "init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams}" > $out/cmdline
+
+      nuke-refs $out/kernel
+    '';
+
+    ipxe_script = pkgs.writeTextFile {
+      executable = false;
+      name = "ipxe";
+      text = ''
+        #!ipxe
+        # TODO: MAKE CONFIGURABLE WITH iPXE VARS for CHAINLOAD
+        kernel http://127.0.0.1:8000/kernel initrd=initrd init=${builtins.unsafeDiscardStringContext config.system.build.toplevel}/init ${toString config.boot.kernelParams}
+        initrd http://127.0.0.1:8000/initrd
+        boot
+      '';
+    };
+
+  };
+
+  formatAttr = "image";
+}
diff --git a/systems/iso.nix b/systems/iso.nix
new file mode 100644
index 000000000000..8e45b1717b0a
--- /dev/null
+++ b/systems/iso.nix
@@ -0,0 +1,60 @@
+{ inputs, ... }@flakeContext:
+let
+  isoModule = { config, lib, pkgs, ... }: {
+    config = {
+      documentation = {
+        nixos = {
+          enable = false;
+        };
+        doc = {
+          enable = false;
+        };
+      };
+      services = {
+        getty = {
+          greetingLine = ''<<< Welcome to Openmesh Xnode/OS ${config.system.nixos.label} (\m) - \l >>>'';
+        };
+      };
+      boot = {
+        loader = {
+          timeout = lib.mkForce 1;
+          grub = {
+            timeoutStyle = lib.mkForce "countdown";
+          };
+        };
+      };
+      isoImage = {
+        forceTextMode = true;
+        makeBiosBootable = true;
+        makeEfiBootable = true;
+        makeUsbBootable = true;
+      };
+      environment = {
+        systemPackages = with pkgs; [
+          prometheus
+          grafana
+#          (callPackage ./xnode-admin {})
+#          (callPackage ./openmesh-core {})
+        ];
+      };
+      networking = {
+        hostName = "xnode";
+      };
+      users = {
+        users = {
+          "xnode" = {
+            isNormalUser = true;
+            password = "xnode";
+          };
+        };
+      };
+    };
+  };
+in
+inputs.nixos-generators.nixosGenerate {
+  system = "x86_64-linux";
+  format = "iso";
+  modules = [
+    isoModule
+  ];
+}
diff --git a/systems/netboot.nix b/systems/netboot.nix
new file mode 100644
index 000000000000..a5964e793888
--- /dev/null
+++ b/systems/netboot.nix
@@ -0,0 +1,54 @@
+{ inputs, ... }@flakeContext:
+let
+  netboot = { config, lib, pkgs, ... }: {
+    imports = [
+      ../repo/modules/services/openmesh/xnode/admin.nix
+    ];
+    config = {
+      documentation = {
+        nixos = {
+          enable = false;
+        };
+        doc = {
+          enable = false;
+        };
+      };
+      services = {
+        openmesh = {
+          xnode = {
+            admin = {
+              enable = true;
+            };
+          };
+        };
+        getty = {
+          greetingLine = ''<<< Welcome to Openmesh Xnode/OS ${config.system.nixos.label} (\m) - \l >>>'';
+        };
+      };
+      environment = {
+        systemPackages = with pkgs; [
+          nyancat
+        ];
+      };
+      networking = {
+        hostName = "xnode";
+      };
+      users = {
+        users = {
+          xnode = {
+            isNormalUser = true;
+            password = "xnode";
+          };
+        };
+      };
+    };
+  };
+in
+inputs.nixos-generators.nixosGenerate {
+  system = "x86_64-linux";
+  customFormats = { "netboot" = import ./custom-formats/netboot.nix; };
+  format = "netboot";
+  modules = [
+    netboot
+  ];
+}
