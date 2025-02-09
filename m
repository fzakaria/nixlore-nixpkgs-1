From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.boinc: add virtualbox.enable option
Date: Sun, 09 Feb 2025 10:25:38 +0000
Message-ID: <380592.patch.c481c1f38e26@nixpkgs.nixlore.dev>
In-Reply-To: <380592@nixpkgs.nixlore.dev>
References: <380592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380592/commits/c481c1f38e26d7f911fa9c43cfbc92554ec0ba52
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/computing/boinc/client.nix       | 23 ++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/computing/boinc/client.nix b/nixos/modules/services/computing/boinc/client.nix
index e7e13160989b..72f2442f9f21 100644
--- a/nixos/modules/services/computing/boinc/client.nix
+++ b/nixos/modules/services/computing/boinc/client.nix
@@ -54,6 +54,18 @@ in
       '';
     };
 
+    virtualbox = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        example = lib.literalExpression "true";
+        description = ''
+          This would add the boinc user to the virtualbox's group, as well as
+          enable the virtualbox service.
+        '';
+      };
+    };
+
     extraEnvPackages = lib.mkOption {
       type = lib.types.listOf lib.types.package;
       default = [ ];
@@ -62,9 +74,9 @@ in
         Additional packages to make available in the environment in which
         BOINC will run. Common choices are:
 
-        - {var}`pkgs.virtualbox`:
-          The VirtualBox virtual machine framework. Required by some BOINC
-          projects, such as ATLAS@home.
+        Please note that putting `pkgs.virtualbox` here would result the
+        non-wrapped version being used, and it will not work.
+
         - {var}`pkgs.ocl-icd`:
           OpenCL infrastructure library. Required by BOINC projects that
           use OpenCL, in addition to a device-specific OpenCL driver.
@@ -88,9 +100,14 @@ in
       description = "BOINC Client";
       home = cfg.dataDir;
       isSystemUser = true;
+      extraGroups = lib.mkIf cfg.virtualbox.enable [ "vboxusers" ];
     };
     users.groups.boinc = { };
 
+    virtualisation.virtualbox.host = lib.mkIf cfg.virtualbox.enable {
+      enable = true;
+    };
+
     systemd.tmpfiles.rules = [
       "d '${cfg.dataDir}' - boinc boinc - -"
     ];
