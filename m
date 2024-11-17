From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/g810-led: fix module
Date: Sun, 17 Nov 2024 14:45:37 +0000
Message-ID: <356721.patch.c7af27341c97@nixpkgs.nixlore.dev>
In-Reply-To: <356721@nixpkgs.nixlore.dev>
References: <356721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356721/commits/c7af27341c97865807431fd18b2be218f945caf1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8fac714b783f6959ad32f07976a6ab5413011bd5)
---
 nixos/modules/services/hardware/g810-led.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/g810-led.nix b/nixos/modules/services/hardware/g810-led.nix
index 25472f0ac1e6..d8918b64a6f0 100644
--- a/nixos/modules/services/hardware/g810-led.nix
+++ b/nixos/modules/services/hardware/g810-led.nix
@@ -36,9 +36,9 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    environment.etc."g810-led/profile" = lib.mkIf (cfg.profile != null) cfg.profile;
+    environment.etc."g810-led/profile".text = lib.mkIf (cfg.profile != null) cfg.profile;
 
-    services.udev.packages = [ config.package ];
+    services.udev.packages = [ cfg.package ];
   };
 
   meta.maintainers = with lib.maintainers; [ GaetanLepage ];
