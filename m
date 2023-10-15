From: "nixos script" <paul@fauchon.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-epp-go: init at 0.1.1-1
Date: Sun, 15 Oct 2023 05:42:14 +0000
Message-ID: <261156.patch.f11793a088a8@nixpkgs.nixlore.dev>
In-Reply-To: <261156@nixpkgs.nixlore.dev>
References: <261156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261156/commits/f11793a088a84fa8bb720731b556ddcdd56c30f2
X-GitHub-Login: lamarios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/services/hardware/auto-epp-go: init

module to set up auto-epp-go with its kernel parameter, systemd service and config file
---
 maintainers/maintainer-list.nix               |  6 ++
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/hardware/auto-epp-go.nix | 59 +++++++++++++++++++
 pkgs/tools/system/auto-epp-go/default.nix     | 27 +++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 5 files changed, 95 insertions(+)
 create mode 100644 nixos/modules/services/hardware/auto-epp-go.nix
 create mode 100644 pkgs/tools/system/auto-epp-go/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d92d24f883d9..9a423f5d1897 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9703,6 +9703,12 @@
     githubId = 55911173;
     name = "Gwendolyn Quasebarth";
   };
+  lamarios = {
+    matrix = "@lamarios:matrix.org";
+    github = "lamarios";
+    githubId = 1192563;
+    name = "Paul Fauchon";
+  };
   lambda-11235 = {
     email = "taranlynn0@gmail.com";
     github = "lambda-11235";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b51e2786797e..c0c93bf384dc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -506,6 +506,7 @@
   ./services/hardware/argonone.nix
   ./services/hardware/asusd.nix
   ./services/hardware/auto-cpufreq.nix
+  ./services/hardware/auto-epp-go.nix
   ./services/hardware/bluetooth.nix
   ./services/hardware/bolt.nix
   ./services/hardware/brltty.nix
diff --git a/nixos/modules/services/hardware/auto-epp-go.nix b/nixos/modules/services/hardware/auto-epp-go.nix
new file mode 100644
index 000000000000..d21d89dd7bc3
--- /dev/null
+++ b/nixos/modules/services/hardware/auto-epp-go.nix
@@ -0,0 +1,59 @@
+{ config, lib, pkgs, ... }:
+with lib;
+
+let
+
+ cfg = config.services.auto-epp;
+ package = pkgs.auto-epp-go;
+
+in {
+ options = {
+
+    services.auto-epp = {
+      enable = mkEnableOption (lib.mdDoc "auto-epp for amd active pstate");
+      batState= mkOption {
+        type = types.str;
+        default = "power";
+        description = lib.mdDoc "energy_performance_preference when on battery";
+      };
+
+     acState= mkOption {
+        type = types.str;
+        default = "balance_performance";
+        description = lib.mdDoc "energy_performance_preference when plugged in";
+      };
+
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    boot.kernelParams = [
+      "amd_pstate=active"
+    ];
+
+    environment.etc."auto-epp-go.conf".text = ''
+     [Settings]
+     epp_state_for_AC=${cfg.acState}
+     epp_state_for_BAT=${cfg.batState}
+    '';
+
+    systemd.packages = [ package ];
+
+    systemd.services.auto-epp = {
+      enable = true;
+      after = [ "network.target" "network-online.target"  ];
+      description = "auto-epp-go - Automatic EPP Changer for amd-pstate-epp";
+      serviceConfig = {
+        Type = "simple";
+        User = "root";
+        ExecStart = "${package}/bin/auto-epp-go";
+        Restart = "on-failure";
+      };
+
+      wantedBy  = [ "multi-user.target" ];
+    };
+
+  };
+}
diff --git a/pkgs/tools/system/auto-epp-go/default.nix b/pkgs/tools/system/auto-epp-go/default.nix
new file mode 100644
index 000000000000..a5f031e292a9
--- /dev/null
+++ b/pkgs/tools/system/auto-epp-go/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage rec {
+  pname = "auto-epp-go";
+  version = "0.1.1-1";
+
+  goPackagePath = "github.com/tfkhdyt/auto-epp-go";
+
+  ldflags = [ "-s" "-w" ];
+
+  src = fetchFromGitHub {
+    owner = "tfkhdyt";
+    repo = "auto-epp-go";
+    rev = "v${version}";
+    sha256 = "sha256-AeBdXO5I9etmqSiAak0T9LDrwtAT8fHM/5gHRplrhbM=";
+  };
+
+  meta = with lib; {
+    mainProgram = "${pname}";
+    homepage = "https://github.com/tfkhdyt/auto-epp-go";
+    description =
+      "Auto-epp for amd processors when amd_pstate=active";
+    platforms = platforms.linux;
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.lamarios ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e73a33b03027..3e6e54366642 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41202,6 +41202,8 @@ with pkgs;
 
   auto-cpufreq = callPackage ../tools/system/auto-cpufreq {  };
 
+  auto-epp-go = callPackage ../tools/system/auto-epp-go {  };
+
   thermald = callPackage ../tools/system/thermald { };
 
   therion = callPackage ../applications/misc/therion { };
