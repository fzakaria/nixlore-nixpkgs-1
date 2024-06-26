From: "Patrick Collins" <Patricol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hardware.printers.ensurePrinters rerun on cups restart
Date: Wed, 26 Jun 2024 03:43:30 +0000
Message-ID: <322565.patch.4fae107b770f@nixpkgs.nixlore.dev>
In-Reply-To: <322565@nixpkgs.nixlore.dev>
References: <322565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322565/commits/4fae107b770f204ff3178e41d0ed585da7122637
X-GitHub-Login: Patricol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ensurePrinters had failed to handle services.printing.stateless=true; and wouldn't rerun even when cups was restarted.
---
 nixos/modules/hardware/printers.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
index ace900d88586..aa2c9565d934 100644
--- a/nixos/modules/hardware/printers.nix
+++ b/nixos/modules/hardware/printers.nix
@@ -120,6 +120,7 @@ in {
       wantedBy = [ "multi-user.target" ];
       wants = [ "cups.service" ];
       after = [ "cups.service" ];
+      partOf = [ "cups.service" ];
 
       serviceConfig = {
         Type = "oneshot";
