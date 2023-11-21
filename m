From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: Support defining machineId
Date: Tue, 21 Nov 2023 16:42:52 +0000
Message-ID: <268995.patch.9ac50e1c12c5@nixpkgs.nixlore.dev>
In-Reply-To: <268995@nixpkgs.nixlore.dev>
References: <268995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268995/commits/9ac50e1c12c58eb81f5f2baea3293d39c6581b30
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quite useful for “impermanent” (root-on-tmpfs) configurations.
---
 nixos/modules/system/boot/systemd.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 68a8c1f37ed5..da42d98492fe 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -413,6 +413,16 @@ in
         time units include "ms", "s", "min", "h", "d", and "w".
       '';
     };
+
+    systemd.machineId = mkOption {
+      # A regexp matching (exactly) UUIDv4s, represented in hexadecimal without dashes.
+      type = with types; nullOr
+        (strMatching "[[:xdigit:]]{12}4[[:xdigit:]]{3}[89ab][[:xdigit:]]{15}");
+      description = ''
+        Persistent {manpage}`machine-id(5)` for systemd,
+        as a hex-encoded UUIDv4 without dashes.
+      '';
+    };
   };
 
 
@@ -629,7 +639,10 @@ in
     # https://github.com/systemd/systemd/pull/12226
     boot.kernel.sysctl."kernel.pid_max" = mkIf pkgs.stdenv.is64bit (lib.mkDefault 4194304);
 
-    boot.kernelParams = optional (!cfg.enableUnifiedCgroupHierarchy) "systemd.unified_cgroup_hierarchy=0";
+    boot.kernelParams = lib.foldr (a: b: a ++ b) [] [
+      (optional (cfg.machineId != null) "systemd.machine_id=${cfg.machineId}")
+      (optional (!cfg.enableUnifiedCgroupHierarchy) "systemd.unified_cgroup_hierarchy=0")
+    ];
 
     # Avoid potentially degraded system state due to
     # "Userspace Out-Of-Memory (OOM) Killer was skipped because of a failed condition check (ConditionControlGroupController=v2)."
