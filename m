From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rosetta: Support AOT caching
Date: Mon, 29 Jul 2024 09:16:41 +0000
Message-ID: <330829.patch.3e47a87d4160@nixpkgs.nixlore.dev>
In-Reply-To: <330829@nixpkgs.nixlore.dev>
References: <330829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330829/commits/3e47a87d4160fb2b217ded8ca8d8ace9f5da3292
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When AOT Caching is enabled on the MacOS host, Rosetta
will mount a caching daemon `rosettad` which can be run
to do AOT translation.
---
 nixos/modules/virtualisation/rosetta.nix | 25 ++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/nixos/modules/virtualisation/rosetta.nix b/nixos/modules/virtualisation/rosetta.nix
index c4780ae1a81d..d0c1a6bb24e2 100644
--- a/nixos/modules/virtualisation/rosetta.nix
+++ b/nixos/modules/virtualisation/rosetta.nix
@@ -19,6 +19,19 @@ in
       '';
     };
 
+    virtualisation.rosetta.cachingUnixSocket = lib.mkOption {
+      type = types.str;
+      description = ''
+        The unix socket path for the Rosetta AOT caching daemon.
+
+        The default corrseponds to
+        [`VZLinuxRosettaDirectoryShare.CachingOptions.defaultUnixSocket`](https://developer.apple.com/documentation/virtualization/vzlinuxrosettadirectoryshare/cachingoptions/4230791-defaultunixsocket)
+        which is also what UTM uses.
+
+      '';
+      default = "/run/rosettad/rosetta.sock";
+    };
+
     virtualisation.rosetta.mountPoint = lib.mkOption {
       type = types.str;
       default = "/run/rosetta";
@@ -78,4 +91,16 @@ in
       wrapInterpreterInShell = false;
     };
   };
+  systemd.services.rosettad = {
+    wantedBy = [ "multi-user.target" ];
+    unitConfig = {
+      ConditionPathExists = "${cfg.mountPoint}/rosettad";
+    };
+    serviceConfig = {
+      CacheDirectory = "rosettad";
+      RuntimeDirectory = "rosettad";
+      ExecStart = "${cfg.mountPoint}/rosettad daemon $CACHE_DIRECTORY";
+      Restart = "always";
+    };
+  };
 }
