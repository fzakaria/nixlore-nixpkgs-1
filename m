From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/nsswitch: Add nssDatabases.netgroup option
Date: Mon, 06 May 2024 18:14:19 +0000
Message-ID: <309612.patch.89c1fc694386@nixpkgs.nixlore.dev>
In-Reply-To: <309612@nixpkgs.nixlore.dev>
References: <309612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309612/commits/89c1fc6943861aec798f954a6a87d3c43daa37e2
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nsswitch.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
index 0bcb9eddc05a..ddc7f2b8b0c0 100644
--- a/nixos/modules/config/nsswitch.nix
+++ b/nixos/modules/config/nsswitch.nix
@@ -50,6 +50,18 @@ with lib;
         default = [];
       };
 
+      netgroup = mkOption {
+        type = types.listOf types.str;
+        description = ''
+          List of netgroup entries to configure in {file}`/etc/nsswitch.conf`.
+
+          Note that "files" is always prepended.
+
+          This option only takes effect if nscd is enabled.
+        '';
+        default = [];
+      };
+
       shadow = mkOption {
         type = types.listOf types.str;
         description = ''
@@ -134,6 +146,7 @@ with lib;
       rpc:       files
 
       sudoers:   ${concatStringsSep " " config.system.nssDatabases.sudoers}
+      netgroup:  ${concatStringsSep " " config.system.nssDatabases.netgroup}
     '';
 
     system.nssDatabases = {
@@ -146,6 +159,7 @@ with lib;
       ];
       services = mkBefore [ "files" ];
       sudoers = mkBefore [ "files" ];
+      netgroup = mkBefore [ "files" ];
     };
   };
 }
