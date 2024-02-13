From: "nu-nu-ko" <153512689+nu-nu-ko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/navidrome: add nu-nu-ko to maintainers
Date: Tue, 13 Feb 2024 23:18:44 +0000
Message-ID: <288687.patch.1c0d10e4f449@nixpkgs.nixlore.dev>
In-Reply-To: <288687@nixpkgs.nixlore.dev>
References: <288687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288687/commits/1c0d10e4f449ffa105edd8b3e130e44a59a72a7b
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/navidrome.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index 112e61885a47..ca1cd6ca43af 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  inherit (lib) mkEnableOption mkPackageOption mkOption;
+  inherit (lib) mkEnableOption mkPackageOption mkOption maintainers;
   inherit (lib.types) bool str;
   cfg = config.services.navidrome;
   settingsFormat = pkgs.formats.json { };
@@ -134,4 +134,5 @@ in
 
       networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.settings.Port ];
     };
+    meta.maintainers = with maintainers; [ nu-nu-ko ];
 }
