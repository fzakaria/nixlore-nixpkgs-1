From: "Niklas Gollenstede" <gollenstede@ibr.cs.tu-bs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/rkvm: add server./client.passwordFile option
Date: Sun, 27 Oct 2024 15:40:03 +0000
Message-ID: <351687.patch.a262d40cfe25@nixpkgs.nixlore.dev>
In-Reply-To: <351687@nixpkgs.nixlore.dev>
References: <351687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351687/commits/a262d40cfe251d2ac5f6f0b6d27bc29df84d7dd8
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/rkvm.nix | 26 ++++++++++++++++++++++++--
 nixos/tests/rkvm/default.nix         |  4 ++--
 nixos/tests/rkvm/password.txt        |  1 +
 3 files changed, 27 insertions(+), 4 deletions(-)
 create mode 100644 nixos/tests/rkvm/password.txt

diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
index a85f8a77bf83..137f43b6c3c1 100644
--- a/nixos/modules/services/misc/rkvm.nix
+++ b/nixos/modules/services/misc/rkvm.nix
@@ -58,7 +58,15 @@ in
 
           } // extraSettings);
         };
+      };
+
+      passwordFile = mkOption {
+        description = ''
+          Path to a file whose contents will be substituted for {option}`.settings.password` at runtime, to avoid placing the password in the nix store.
 
+          The password (i.e., contents of this file) must natch between the server and all connecting clients.
+        '';
+        type = types.nullOr types.path; default = null;
       };
     };
 
@@ -114,7 +122,11 @@ in
 
     systemd.services =
       let
-        mkBase = component: {
+        mkBase = component:
+        let
+          ccfg = cfg.${component};
+        in
+        {
           description = "RKVM ${component}";
           wantedBy = [ "multi-user.target" ];
           after = {
@@ -126,11 +138,21 @@ in
             client = [ "network-online.target" ];
           }.${component};
           serviceConfig = {
-            ExecStart = "${cfg.package}/bin/rkvm-${component} ${toml.generate "rkvm-${component}.toml" cfg.${component}.settings}";
             Restart = "always";
             RestartSec = 5;
             Type = "simple";
           };
+          script = ''
+            ${cfg.package}/bin/rkvm-${component} ${if ccfg.passwordFile == null then (
+              toml.generate "rkvm-${component}.toml" ccfg.settings
+            ) else ''<(
+                settings=$( cat ${
+                  toml.generate "rkvm-${component}.toml" (ccfg.settings // { password = "REPLACE_PASSWORD"; })
+                } ) || exit
+                password=$( cat ${lib.escapeShellArg ccfg.passwordFile} ) || exit
+                printf '%s\n' "''${settings/REPLACE_PASSWORD/$password}"
+            )''}
+          '';
         };
       in
       {
diff --git a/nixos/tests/rkvm/default.nix b/nixos/tests/rkvm/default.nix
index 045933b0fb01..50fdc5312a13 100644
--- a/nixos/tests/rkvm/default.nix
+++ b/nixos/tests/rkvm/default.nix
@@ -6,6 +6,7 @@ let
   #
   snakeoil-cert = ./cert.pem;
   snakeoil-key = ./key.pem;
+  snakeoil-password = builtins.path { path = ./password.txt; };
 in
 {
   name = "rkvm";
@@ -67,9 +68,8 @@ in
         settings = {
           server = "10.0.0.1:5258";
           certificate = snakeoil-cert;
-          key = snakeoil-key;
-          password = "snakeoil";
         };
+        passwordFile = snakeoil-password;
       };
     };
   };
diff --git a/nixos/tests/rkvm/password.txt b/nixos/tests/rkvm/password.txt
new file mode 100644
index 000000000000..583e374d24d2
--- /dev/null
+++ b/nixos/tests/rkvm/password.txt
@@ -0,0 +1 @@
+snakeoil
