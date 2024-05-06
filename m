From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/nsswitch: Add system.nssDatabases.sudoers option
Date: Mon, 06 May 2024 18:14:15 +0000
Message-ID: <309612.patch.8c615280a110@nixpkgs.nixlore.dev>
In-Reply-To: <309612@nixpkgs.nixlore.dev>
References: <309612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309612/commits/8c615280a1100c9f30e0cc063fea86ca5c26d31d
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nsswitch.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
index c7ba9b8eec6a..0bcb9eddc05a 100644
--- a/nixos/modules/config/nsswitch.nix
+++ b/nixos/modules/config/nsswitch.nix
@@ -85,6 +85,18 @@ with lib;
         '';
         default = [];
       };
+
+      sudoers = mkOption {
+        type = types.listOf types.str;
+        description = ''
+          List of sudoers entries to configure in {file}`/etc/nsswitch.conf`.
+
+          Note that "files" is always prepended.
+
+          This option only takes effect if both nscd and sudo are enabled.
+        '';
+        default = [];
+      };
     };
   };
 
@@ -120,6 +132,8 @@ with lib;
       services:  ${concatStringsSep " " config.system.nssDatabases.services}
       protocols: files
       rpc:       files
+
+      sudoers:   ${concatStringsSep " " config.system.nssDatabases.sudoers}
     '';
 
     system.nssDatabases = {
@@ -131,6 +145,7 @@ with lib;
         (mkOrder 1499 [ "dns" ])
       ];
       services = mkBefore [ "files" ];
+      sudoers = mkBefore [ "files" ];
     };
   };
 }
