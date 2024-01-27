From: "elfahor" <elfahor@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/ombi: add baseUrl option
Date: Sat, 27 Jan 2024 18:14:10 +0000
Message-ID: <284311.patch.bfeefa6e408e@nixpkgs.nixlore.dev>
In-Reply-To: <284311@nixpkgs.nixlore.dev>
References: <284311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284311/commits/bfeefa6e408ebaadbb3fb872f018068dfd6f99a1
X-GitHub-Login: Elfahor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The base URL GUI option of Ombi is known to be broken, which is very inconvenient
for reverse proxying with subfolders. The suggested method is to pass the
--baseurl command-line parameter.
This commit thus adds an option to set this parameter to the NixOS Ombi module.
---
 nixos/modules/services/misc/ombi.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
index 8bf6a9b116ec..b5062dd8416b 100644
--- a/nixos/modules/services/misc/ombi.nix
+++ b/nixos/modules/services/misc/ombi.nix
@@ -31,6 +31,12 @@ in {
         description = lib.mdDoc "Open ports in the firewall for the Ombi web interface.";
       };
 
+      baseUrl = mkOption {
+        type = types.str;
+        default = "/";
+        description = lib.mdDoc "The base URL for the Ombi web interface.";
+      };
+
       user = mkOption {
         type = types.str;
         default = "ombi";
@@ -59,7 +65,7 @@ in {
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
-        ExecStart = "${pkgs.ombi}/bin/Ombi --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}'";
+        ExecStart = "${pkgs.ombi}/bin/Ombi --storage '${cfg.dataDir}' --host 'http://*:${toString cfg.port}' --baseurl ${cfg.baseUrl}";
         Restart = "on-failure";
       };
     };
