From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "nixos/navidrome: run nixfmt-rfc-style"
Date: Tue, 21 May 2024 19:23:40 +0000
Message-ID: <313464.patch.6e9378c0390e@nixpkgs.nixlore.dev>
In-Reply-To: <313464@nixpkgs.nixlore.dev>
References: <313464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313464/commits/6e9378c0390e7cdce1477ed4e8b7b88698ea5b27
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a74fd69291a5c3b82a363ff5a1625ba6b0ff9935.
---
 nixos/modules/services/audio/navidrome.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index c986692076ad..a592d3be1022 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -6,12 +6,7 @@
 }:
 
 let
-  inherit (lib)
-    mkEnableOption
-    mkPackageOption
-    mkOption
-    maintainers
-    ;
+  inherit (lib) mkEnableOption mkPackageOption mkOption maintainers;
   inherit (lib.types)
     bool
     port
@@ -156,5 +151,5 @@ in
 
       networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.settings.Port ];
     };
-  meta.maintainers = with maintainers; [ nu-nu-ko ];
+    meta.maintainers = with maintainers; [ nu-nu-ko ];
 }
