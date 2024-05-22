From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/fider: init
Date: Wed, 22 May 2024 15:52:04 +0000
Message-ID: <313713.patch.2117e30ac50f@nixpkgs.nixlore.dev>
In-Reply-To: <313713@nixpkgs.nixlore.dev>
References: <313713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313713/commits/2117e30ac50f94d057f1adb640c3bae08fabfad7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/services/web-apps/fider.nix | 47 +++++++++++++++++++++++
 nixos/tests/all-tests.nix                 |  1 +
 nixos/tests/fider.nix                     | 21 ++++++++++
 pkgs/by-name/fi/fider/package.nix         |  5 +++
 5 files changed, 75 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/fider.nix
 create mode 100644 nixos/tests/fider.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 70482bffed56..2f2c6c3566b4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1353,6 +1353,7 @@
   ./services/web-apps/dolibarr.nix
   ./services/web-apps/engelsystem.nix
   ./services/web-apps/ethercalc.nix
+  ./services/web-apps/fider.nix
   ./services/web-apps/filesender.nix
   ./services/web-apps/firefly-iii.nix
   ./services/web-apps/flarum.nix
diff --git a/nixos/modules/services/web-apps/fider.nix b/nixos/modules/services/web-apps/fider.nix
new file mode 100644
index 000000000000..423e71cb46dc
--- /dev/null
+++ b/nixos/modules/services/web-apps/fider.nix
@@ -0,0 +1,47 @@
+{ config
+, lib
+, pkgs
+, ...
+}:
+let
+  cfg = config.services.fider;
+in
+{
+  options = {
+    services.fider = {
+      enable = lib.mkEnableOption "the Fider server";
+      package = lib.mkPackageOption pkgs "fider" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.fider = {
+      description = "Fider server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      preStart = ''
+        ${lib.getExe cfg.package} migrate
+      '';
+      environment = {
+        DATABASE_URL = "postgres://fider_ci:fider_ci_pw@postgres:5432/fider_ci?sslmode=disable";
+        JWT_SECRET = "not_so_secret";
+        BASE_URL = "/";
+        EMAIL_NOREPLY = "noreply@fider.io";
+        EMAIL_SMTP_HOST = "mailhog";
+        EMAIL_SMTP_PORT = "1025";
+      };
+      serviceConfig = {
+        ExecStart = ''${lib.getExe cfg.package}'';
+        StateDirectory = "fider";
+        DynamicUser = true;
+        PrivateTmp = "yes";
+        Restart = "on-failure";
+      };
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ drupol ];
+    # doc = ./fider.md;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8146a9b86026..21fb0e6aa492 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -312,6 +312,7 @@ in {
   fenics = handleTest ./fenics.nix {};
   ferm = handleTest ./ferm.nix {};
   ferretdb = handleTest ./ferretdb.nix {};
+  fider = runTest ./fider.nix;
   filesender = handleTest ./filesender.nix {};
   filesystems-overlayfs = runTest ./filesystems-overlayfs.nix;
   firefly-iii = handleTest ./firefly-iii.nix {};
diff --git a/nixos/tests/fider.nix b/nixos/tests/fider.nix
new file mode 100644
index 000000000000..67865417a4a2
--- /dev/null
+++ b/nixos/tests/fider.nix
@@ -0,0 +1,21 @@
+{ lib, ... }:
+
+{
+  name = "fider-server";
+
+  nodes = {
+    machine = { pkgs, ... }: {
+      services.fider = {
+        enable = true;
+      };
+    };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("fider.service")
+    machine.wait_for_open_port(3000)
+  '';
+
+  meta.maintainers = [ lib.maintainers.drupol ];
+}
diff --git a/pkgs/by-name/fi/fider/package.nix b/pkgs/by-name/fi/fider/package.nix
index 953f7e862374..4ecef3533493 100644
--- a/pkgs/by-name/fi/fider/package.nix
+++ b/pkgs/by-name/fi/fider/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   buildNpmPackage,
   esbuild,
+  nixosTests,
 }:
 
 let
@@ -108,6 +109,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) fider;
+  };
+
   meta = {
     description = "Open platform to collect and prioritize feedback";
     homepage = "https://github.com/getfider/fider";
