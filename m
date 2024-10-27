From: "Niklas Gollenstede" <gollenstede@ibr.cs.tu-bs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/rkvm: add server./client.useOwnSlice option
Date: Sun, 27 Oct 2024 15:40:04 +0000
Message-ID: <351687.patch.9b98a01c92e7@nixpkgs.nixlore.dev>
In-Reply-To: <351687@nixpkgs.nixlore.dev>
References: <351687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351687/commits/9b98a01c92e71c598dba70ddf4f98c079698d783
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/rkvm.nix | 13 +++++++++++++
 nixos/tests/rkvm/default.nix         |  1 +
 2 files changed, 14 insertions(+)

diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
index 137f43b6c3c1..d14d7797e623 100644
--- a/nixos/modules/services/misc/rkvm.nix
+++ b/nixos/modules/services/misc/rkvm.nix
@@ -68,6 +68,15 @@ in
         '';
         type = types.nullOr types.path; default = null;
       };
+
+      useOwnSlice = lib.mkEnableOption ''
+        running the rkvm ${component} service with higher priority.
+        You can try this on the server and/or client when the forwarding, esp. the cursor, stutters even on a stable network connection.
+
+        Specifically, this moves the server and/or client from `system.slice` into a new `rkvm.slice`, that is on the same hierarchical level as `system.slice` and `user.slice`.
+        In case of resource contention, the `rkvm-${component}.service` will thus (by default) have the same priority as all other services (or user processes) combined.
+      '';
+
     };
 
   in {
@@ -141,6 +150,7 @@ in
             Restart = "always";
             RestartSec = 5;
             Type = "simple";
+            Slice = lib.mkIf cfg.${component}.useOwnSlice "rkvm.slice";
           };
           script = ''
             ${cfg.package}/bin/rkvm-${component} ${if ccfg.passwordFile == null then (
@@ -159,6 +169,9 @@ in
         rkvm-server = mkIf cfg.server.enable (mkBase "server");
         rkvm-client = mkIf cfg.client.enable (mkBase "client");
       };
+
+      systemd.slices.rkvm = lib.mkIf (cfg.client.useOwnSlice || cfg.server.useOwnSlice) { };
+
   };
 
 }
diff --git a/nixos/tests/rkvm/default.nix b/nixos/tests/rkvm/default.nix
index 50fdc5312a13..89160b60c5d7 100644
--- a/nixos/tests/rkvm/default.nix
+++ b/nixos/tests/rkvm/default.nix
@@ -70,6 +70,7 @@ in
           certificate = snakeoil-cert;
         };
         passwordFile = snakeoil-password;
+        useOwnSlice = true;
       };
     };
   };
