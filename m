From: "arthsmn" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ctrld: init module
Date: Wed, 20 Dec 2023 22:10:17 +0000
Message-ID: <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
In-Reply-To: <275730@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730/commits/662352127b7d49dbb6c2fbf4818aa88e4be9bf76
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/ctrld.nix   | 82 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/ctrld.nix                         | 58 +++++++++++++
 pkgs/by-name/ct/ctrld/package.nix             |  5 +-
 6 files changed, 148 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/networking/ctrld.nix
 create mode 100644 nixos/tests/ctrld.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index ddaf116649c1..113618fb89d2 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -29,6 +29,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - [Clevis](https://github.com/latchset/clevis), a pluggable framework for automated decryption, used to unlock encrypted devices in initrd. Available as [boot.initrd.clevis.enable](#opt-boot.initrd.clevis.enable).
 
+- [Ctrld](https://github.com/Control-D-Inc/ctrld), a highly configurable, multi-protocol DNS forwarding proxy. Available as [services.ctrld](#opt-services.ctrld.enable).
+
 - [TuxClocker](https://github.com/Lurkki14/tuxclocker), a hardware control and monitoring program. Available as [programs.tuxclocker](#opt-programs.tuxclocker.enable).
 
 ## Backward Incompatibilities {#sec-release-24.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 52c6fe5028f1..f564c351a463 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -910,6 +910,7 @@
   ./services/networking/coturn.nix
   ./services/networking/create_ap.nix
   ./services/networking/croc.nix
+  ./services/networking/ctrld.nix
   ./services/networking/dae.nix
   ./services/networking/dante.nix
   ./services/networking/deconz.nix
diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
new file mode 100644
index 000000000000..c49c4b580ced
--- /dev/null
+++ b/nixos/modules/services/networking/ctrld.nix
@@ -0,0 +1,82 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.ctrld;
+  settingsFormat = pkgs.formats.toml {};
+in {
+
+  options.services.ctrld = {
+    enable = mkEnableOption "ctrld, a highly configurable DNS forwarding proxy";
+
+    package = mkPackageOption pkgs "ctrld" {};
+
+    settings = mkOption {
+      type = settingsFormat.type;
+
+      default = {};
+
+      # https://github.com/Control-D-Inc/ctrld/blob/main/README.md#default-config
+      example = {
+        listener."listener.0" = {
+          ip = "";
+          port = 0;
+          restricted = false;
+        };
+
+        network."network.0" = {
+          cidrs = [ "0.0.0.0/0" ];
+          name = "Network 0";
+        };
+
+        service = {
+          log_level = "info";
+          log_path = "";
+        };
+
+        upstream = {
+          "upstream.0" = {
+            bootstrap_ip = "76.76.2.11";
+            endpoint = "https://freedns.controld.com/p1";
+            name = "Control D - Anti-Malware";
+            timeout = 5000;
+            type = "doh";
+          };
+
+          "upstream.1" = {
+            bootstrap_ip = "76.76.2.11";
+            endpoint = "p2.freedns.controld.com";
+            name = "Control D - No Ads";
+            timeout = 3000;
+            type = "doq";
+          };
+        };
+      };
+
+      description = ''
+        Configuration for ctrld, see
+        <https://github.com/Control-D-Inc/ctrld/blob/main/docs/config.md>
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    networking.nameservers = [ "127.0.0.1" ];
+
+    systemd.services.ctrld = {
+      description = "Multiclient DNS forwarding proxy";
+      startLimitIntervalSec = 5;
+      startLimitBurst = 10;
+      serviceConfig = {
+        ExecStart = "${getExe cfg.package} start --config ${settingsFormat.generate "ctrld.toml" cfg.settings}";
+        Restart = "always";
+      };
+      before = [ "nss-lookup.target" ];
+      wants = [ "network-online.target" "nss-lookup.target" ];
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+
+  meta.maintainers = with maintainers; [ arthsmn ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 40b7dd83ddb4..2a4d084d64ef 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -224,6 +224,7 @@ in {
   coturn = handleTest ./coturn.nix {};
   couchdb = handleTest ./couchdb.nix {};
   cri-o = handleTestOn ["aarch64-linux" "x86_64-linux"] ./cri-o.nix {};
+  ctrld = handleTest ./ctrld.nix {};
   cups-pdf = handleTest ./cups-pdf.nix {};
   curl-impersonate = handleTest ./curl-impersonate.nix {};
   custom-ca = handleTest ./custom-ca.nix {};
diff --git a/nixos/tests/ctrld.nix b/nixos/tests/ctrld.nix
new file mode 100644
index 000000000000..f560353e9dc1
--- /dev/null
+++ b/nixos/tests/ctrld.nix
@@ -0,0 +1,58 @@
+
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "ctrld";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ arthsmn ];
+  };
+
+  nodes = {
+    client = { pkgs, ... }: {
+      environment.systemPackages = [ pkgs.dig ];
+      services.ctrld = {
+        enable = true;
+        settings = {
+          listener."listener.0" = {
+            ip = "";
+            port = 0;
+            restricted = false;
+          };
+
+          network."network.0" = {
+            cidrs = [ "0.0.0.0/0" ];
+            name = "Network 0";
+          };
+
+          service = {
+            log_level = "info";
+            log_path = "";
+          };
+
+          upstream = {
+            "upstream.0" = {
+              bootstrap_ip = "76.76.2.11";
+              endpoint = "https://freedns.controld.com/p1";
+              name = "Control D - Anti-Malware";
+              timeout = 5000;
+              type = "doh";
+            };
+
+            "upstream.1" = {
+              bootstrap_ip = "76.76.2.11";
+              endpoint = "p2.freedns.controld.com";
+              name = "Control D - No Ads";
+              timeout = 3000;
+              type = "doq";
+            };
+          };
+        };
+      };
+    };
+  };
+
+  # https://github.com/Control-D-Inc/ctrld#basic-run-mode
+  testScript = ''
+    client.wait_for_unit("ctrld")
+    client.wait_until_succeeds("dig verify.controld.com @127.0.0.1 +short")
+  '';
+})
diff --git a/pkgs/by-name/ct/ctrld/package.nix b/pkgs/by-name/ct/ctrld/package.nix
index c8cabd6bca49..e029aa684596 100644
--- a/pkgs/by-name/ct/ctrld/package.nix
+++ b/pkgs/by-name/ct/ctrld/package.nix
@@ -1,6 +1,7 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, nixosTests
 }:
 
 buildGoModule rec {
@@ -23,9 +24,11 @@ buildGoModule rec {
     "-X=main.commit=${src.rev}"
   ];
 
-  # Tests need internet
+  # Requires network
   doCheck = false;
 
+  passthru.tests = nixosTests.ctrld;
+
   meta = with lib; {
     description = "A highly configurable, multi-protocol DNS forwarding proxy";
     homepage = "https://github.com/Control-D-Inc/ctrld";
