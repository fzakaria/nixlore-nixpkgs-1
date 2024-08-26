From: "Nessdoor" <entropy.overseer@entropic.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kerberos_server: add roles.{kdc,administrationServer,passwordChangeServer} option
Date: Mon, 26 Aug 2024 00:17:37 +0000
Message-ID: <337364.patch.2e132e5ea7ad@nixpkgs.nixlore.dev>
In-Reply-To: <337364@nixpkgs.nixlore.dev>
References: <337364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337364/commits/2e132e5ea7ad4f1fdc23acbe66718d4add3e2fb3
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow for the separate (de)activation of the different server daemons that
compose a Kerberos server.
---
 .../services/system/kerberos/default.nix      | 23 +++++++++++++++++++
 .../services/system/kerberos/heimdal.nix      |  3 +++
 .../modules/services/system/kerberos/mit.nix  |  2 ++
 3 files changed, 28 insertions(+)

diff --git a/nixos/modules/services/system/kerberos/default.nix b/nixos/modules/services/system/kerberos/default.nix
index 90baae98624f..3aae5383e178 100644
--- a/nixos/modules/services/system/kerberos/default.nix
+++ b/nixos/modules/services/system/kerberos/default.nix
@@ -30,6 +30,29 @@ in
     services.kerberos_server = {
       enable = lib.mkEnableOption "the kerberos authentication server";
 
+      roles = {
+        kdc = mkOption {
+          type = types.bool;
+          default = true;
+          description = "Enable the Key Distribution Center daemon.";
+        };
+        administrationServer = mkOption {
+          type = types.bool;
+          default = true;
+          description = "Enable the administration server daemon (kadmind).";
+        };
+        passwordChangeServer = mkOption {
+          type = types.bool;
+          default = true;
+          description = ''
+            Enable the password changing server daemon (kpasswdd).
+
+            This option is meaningful only for Heimdal-based servers, as
+            kpasswdd is built into the MIT Kerberos kadmind daemon.
+          '';
+        };
+      };
+
       settings = mkOption {
         type = format.type;
         description = ''
diff --git a/nixos/modules/services/system/kerberos/heimdal.nix b/nixos/modules/services/system/kerberos/heimdal.nix
index 4c1df2088ae3..af7767089d75 100644
--- a/nixos/modules/services/system/kerberos/heimdal.nix
+++ b/nixos/modules/services/system/kerberos/heimdal.nix
@@ -67,6 +67,7 @@ in
       });
 
     systemd.services.kadmind = {
+      enable = cfg.roles.administrationServer;
       description = "Kerberos Administration Daemon";
       partOf = [ "kerberos-server.target" ];
       wantedBy = [ "kerberos-server.target" ];
@@ -79,6 +80,7 @@ in
     };
 
     systemd.services.kdc = {
+      enable = cfg.roles.kdc;
       description = "Key Distribution Center daemon";
       partOf = [ "kerberos-server.target" ];
       wantedBy = [ "kerberos-server.target" ];
@@ -91,6 +93,7 @@ in
     };
 
     systemd.services.kpasswdd = {
+      enable = cfg.roles.passwordChangeServer;
       description = "Kerberos Password Changing daemon";
       partOf = [ "kerberos-server.target" ];
       wantedBy = [ "kerberos-server.target" ];
diff --git a/nixos/modules/services/system/kerberos/mit.nix b/nixos/modules/services/system/kerberos/mit.nix
index c698468dddee..941b6b521a02 100644
--- a/nixos/modules/services/system/kerberos/mit.nix
+++ b/nixos/modules/services/system/kerberos/mit.nix
@@ -71,6 +71,7 @@ in
     };
 
     systemd.services.kadmind = {
+      enable = cfg.roles.administrationServer;
       description = "Kerberos Administration Daemon";
       partOf = [ "kerberos-server.target" ];
       wantedBy = [ "kerberos-server.target" ];
@@ -84,6 +85,7 @@ in
     };
 
     systemd.services.kdc = {
+      enable = cfg.roles.kdc;
       description = "Key Distribution Center daemon";
       partOf = [ "kerberos-server.target" ];
       wantedBy = [ "kerberos-server.target" ];
