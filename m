From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/slurm: if dbd and ctld run on the same node, start dbd first
Date: Thu, 16 Nov 2023 18:28:24 +0000
Message-ID: <267936.patch.12c9321969f2@nixpkgs.nixlore.dev>
In-Reply-To: <267936@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936/commits/12c9321969f2f5f84c1fc10f1a0a04af2a4af099
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/computing/slurm/slurm.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
index f4a7c2c60fad..049c55543893 100644
--- a/nixos/modules/services/computing/slurm/slurm.nix
+++ b/nixos/modules/services/computing/slurm/slurm.nix
@@ -400,8 +400,19 @@ in
         ++ lib.optional cfg.enableSrunX11 slurm-spank-x11;
 
       wantedBy = [ "multi-user.target" ];
-      after = [ "network-online.target" "munged.service" ];
-      requires = [ "munged.service" ];
+      after = [
+        "network-online.target"
+        "munged.service"
+      ] ++ lib.optionals cfg.dbdserver.enable [
+        # If slurmdbd runs on the same server, start it first
+        "slurmdbd.service"
+      ];
+
+      requires = [
+        "munged.service"
+      ] ++ lib.optionals cfg.dbdserver.enable [
+        "slurmdbd.service"
+      ];
 
       serviceConfig = {
         Type = "simple";
