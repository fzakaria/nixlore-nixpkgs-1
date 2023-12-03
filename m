From: "Marco" <m@manzillo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added additional startup options for Ombi
Date: Sun, 03 Dec 2023 19:09:54 +0000
Message-ID: <271910.patch.99cd3f8f1add@nixpkgs.nixlore.dev>
In-Reply-To: <271910@nixpkgs.nixlore.dev>
References: <271910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271910/commits/99cd3f8f1adda414e9e243579dc1364a4cee9c71
X-GitHub-Login: mpapamanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See Startup parameters at https://docs.ombi.app/info/startup-parameters
---
 nixos/modules/services/misc/ombi.nix | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
index 8bf6a9b116ec..6d29325b682a 100644
--- a/nixos/modules/services/misc/ombi.nix
+++ b/nixos/modules/services/misc/ombi.nix
@@ -19,12 +19,32 @@ in {
         description = lib.mdDoc "The directory where Ombi stores its data files.";
       };
 
+      address = mkOption {
+        type = types.nullOr types.str;
+        default = "*";
+        example = "localhost";
+        description = lib.mdDoc ''
+          The address the Ombi web interface will bind to (e.g. localhost,
+          127.0.0.1 or *).
+        '';
+      };
+
       port = mkOption {
         type = types.port;
         default = 5000;
         description = lib.mdDoc "The port for the Ombi web interface.";
       };
 
+      baseUrl = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = "/ombi";
+        description = lib.mdDoc ''
+          The base url where the web interface is served from. Useful with
+          reverse proxies.
+        '';
+      };
+
       openFirewall = mkOption {
         type = types.bool;
         default = false;
@@ -59,7 +79,10 @@ in {
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        ExecStart = "${pkgs.ombi}/bin/Ombi --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}'";
+        ExecStart = "${pkgs.ombi}/bin/Ombi --storage '${cfg.dataDir}' --host " +
+          "http://${if (cfg.address != null) then cfg.address else "*"}:" +
+          toString cfg.port +
+          optionalString (cfg.baseUrl != null) " --baseurl ${cfg.baseUrl}";
         Restart = "on-failure";
       };
     };
