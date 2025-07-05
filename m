From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nscd: add option to configure nsncd worker count
Date: Sat, 05 Jul 2025 12:12:36 +0000
Message-ID: <422695.patch.623da67a2962@nixpkgs.nixlore.dev>
In-Reply-To: <422695@nixpkgs.nixlore.dev>
References: <422695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422695/commits/623da67a296241bb475478dcd61afec2b0699179
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/nscd.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
index ad5ccbcd335a..4e2ce8de084e 100644
--- a/nixos/modules/services/system/nscd.nix
+++ b/nixos/modules/services/system/nscd.nix
@@ -79,6 +79,15 @@ in
         '';
       };
 
+      workerThreads = lib.mkOption {
+        type = lib.types.number;
+        default = 8;
+        description = ''
+          Amount of worker threads nsncd will spawn.
+          This option takes no effect when enableNsncd is set to false.
+        '';
+      };
+
     };
 
   };
@@ -143,7 +152,10 @@ in
         RemoveIPC = true;
         PrivateTmp = true;
         # https://github.com/twosigma/nsncd/pull/33/files#r1496927653
-        Environment = [ "NSNCD_HANDOFF_TIMEOUT=10" ];
+        Environment = [
+          "NSNCD_HANDOFF_TIMEOUT=10"
+          "NSNCD_WORKER_COUNT=${toString cfg.workerThreads}"
+        ];
         NoNewPrivileges = true;
         RestrictSUIDSGID = true;
         ProtectSystem = "strict";
