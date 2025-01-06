From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nix-optimize: allow single string for dates, require singleLineStr
Date: Mon, 06 Jan 2025 16:06:00 +0000
Message-ID: <371483.patch.45856c743bba@nixpkgs.nixlore.dev>
In-Reply-To: <371483@nixpkgs.nixlore.dev>
References: <371483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371483/commits/45856c743bbabaa2dedd762580dee1ced8695ccc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-optimise.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/nix-optimise.nix b/nixos/modules/services/misc/nix-optimise.nix
index f3724a5a78cf..05549c1f65b5 100644
--- a/nixos/modules/services/misc/nix-optimise.nix
+++ b/nixos/modules/services/misc/nix-optimise.nix
@@ -14,11 +14,12 @@ in
       };
 
       dates = lib.mkOption {
-        default = ["03:45"];
-        type = with lib.types; listOf str;
+        default = "03:45";
+        type = with lib.types; either singleLineStr (listOf singleLineStr);
+        example = "weekly";
         description = ''
           Specification (in the format described by
-          {manpage}`systemd.time(7)`) of the time at
+          {manpage}`systemd.time(7)`) of the time(s) at
           which the optimiser will run.
         '';
       };
@@ -67,7 +68,9 @@ in
         # No point this if the nix daemon (and thus the nix store) is outside
         unitConfig.ConditionPathIsReadWrite = "/nix/var/nix/daemon-socket";
         serviceConfig.ExecStart = "${config.nix.package}/bin/nix-store --optimise";
-        startAt = lib.optionals cfg.automatic cfg.dates;
+        startAt = lib.optionals cfg.automatic (
+          if builtins.isString cfg.dates then [ cfg.dates ] else cfg.dates
+        );
       };
 
       timers.nix-optimise = lib.mkIf cfg.automatic {
