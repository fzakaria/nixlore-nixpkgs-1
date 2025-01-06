From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nix-gc: allow list of strings for dates
Date: Mon, 06 Jan 2025 16:05:59 +0000
Message-ID: <371483.patch.66af7af1fcc0@nixpkgs.nixlore.dev>
In-Reply-To: <371483@nixpkgs.nixlore.dev>
References: <371483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371483/commits/66af7af1fcc0d5f9a229ef899725e2648e018da5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-gc.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
index 56d176d81d36..d8b08dac4ce8 100644
--- a/nixos/modules/services/misc/nix-gc.nix
+++ b/nixos/modules/services/misc/nix-gc.nix
@@ -19,14 +19,14 @@ in
       };
 
       dates = lib.mkOption {
-        type = lib.types.singleLineStr;
+        type = with lib.types; either singleLineStr (listOf singleLineStr);
         default = "03:15";
         example = "weekly";
         description = ''
           How often or when garbage collection is performed. For most desktop and server systems
           a sufficient garbage collection is once a week.
 
-          This value must be a calendar event in the format specified by
+          This value must be a calendar event or a list of calendar events in the format specified by
           {manpage}`systemd.time(7)`.
         '';
       };
@@ -86,7 +86,9 @@ in
       description = "Nix Garbage Collector";
       script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
       serviceConfig.Type = "oneshot";
-      startAt = lib.optional cfg.automatic cfg.dates;
+      startAt = lib.optionals cfg.automatic (
+        if builtins.isString cfg.dates then [ cfg.dates ] else cfg.dates
+      );
     };
 
     systemd.timers.nix-gc = lib.mkIf cfg.automatic {
