From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] systemd-journal-gateway: use LoadCredentials instead of depending on file system permissions
Date: Thu, 21 Mar 2024 23:10:38 +0000
Message-ID: <297870.patch.09065c5cca0c@nixpkgs.nixlore.dev>
In-Reply-To: <297870@nixpkgs.nixlore.dev>
References: <297870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297870/commits/09065c5cca0c3dfc497aa7e7f4c4c3b48a2b8886
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/systemd/journald-gateway.nix  | 23 ++++++++++++++-----
 nixos/tests/systemd-journal-gateway.nix       |  2 --
 2 files changed, 17 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/journald-gateway.nix b/nixos/modules/system/boot/systemd/journald-gateway.nix
index 854965282344..0bbf39d6c9fb 100644
--- a/nixos/modules/system/boot/systemd/journald-gateway.nix
+++ b/nixos/modules/system/boot/systemd/journald-gateway.nix
@@ -3,10 +3,14 @@
 let
   cfg = config.services.journald.gateway;
 
-  cliArgs = lib.cli.toGNUCommandLineShell { } {
-    # If either of these are null / false, they are not passed in the command-line
-    inherit (cfg) cert key trust system user merge;
-  };
+  cliArgs = lib.cli.toGNUCommandLineShell { }
+    ({
+      # If either of these are null / false, they are not passed in the command-line
+      inherit (cfg) system user merge;
+    } //
+    lib.optionalAttrs (cfg.cert != null) { cert = ''''${CREDENTIALS_DIRECTORY}/cert.pem''; } //
+    lib.optionalAttrs (cfg.key != null) { key = ''''${CREDENTIALS_DIRECTORY}/key.pem''; } //
+    lib.optionalAttrs (cfg.trust != null) { trust = ''''${CREDENTIALS_DIRECTORY}/ca.pem''; });
 in
 {
   meta.maintainers = [ lib.maintainers.raitobezarius ];
@@ -117,11 +121,18 @@ in
     users.users.systemd-journal-gateway.group = "systemd-journal-gateway";
     users.groups.systemd-journal-gateway.gid = config.ids.gids.systemd-journal-gateway;
 
-    systemd.services.systemd-journal-gatewayd.serviceConfig.ExecStart = [
+    systemd.services.systemd-journal-gatewayd.serviceConfig = {
+      LoadCredential =
+        lib.optional (cfg.cert != null) "cert.pem:${cfg.cert}" ++
+        lib.optional (cfg.key != null) "key.pem:${cfg.key}" ++
+        lib.optional (cfg.trust != null) "ca.pem:${cfg.trust}";
+
+      ExecStart = [
         # Clear the default command line
         ""
         "${pkgs.systemd}/lib/systemd/systemd-journal-gatewayd ${cliArgs}"
-    ];
+      ];
+    };
 
     systemd.sockets.systemd-journal-gatewayd = {
       wantedBy = [ "sockets.target" ];
diff --git a/nixos/tests/systemd-journal-gateway.nix b/nixos/tests/systemd-journal-gateway.nix
index 83b79f5cd264..e43cb876c368 100644
--- a/nixos/tests/systemd-journal-gateway.nix
+++ b/nixos/tests/systemd-journal-gateway.nix
@@ -43,8 +43,6 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
 
     def copy_pem(file: str):
       machine.copy_from_host(source=f"{tmpdir}/{file}", target=f"/run/secrets/{file}")
-      machine.succeed(f"chmod 600 /run/secrets/{file}")
-      machine.succeed(f"chown systemd-journal-gateway /run/secrets/{file}")
 
     with subtest("Copying keys and certificates"):
       machine.succeed("mkdir -p /run/secrets/{client,server}")
