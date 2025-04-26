From: "tempergate" <kate@tempergate.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update nh.nix to prevent uses NH_FLAKE instead of FLAKE
Date: Sat, 26 Apr 2025 22:44:13 +0000
Message-ID: <402161.patch.860541165fdb@nixpkgs.nixlore.dev>
In-Reply-To: <402161@nixpkgs.nixlore.dev>
References: <402161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402161/commits/860541165fdbceb54f664eb7af5b4e3c9ff4341d
X-GitHub-Login: tempergate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

! nh 4.0.0 now uses NH_FLAKE instead of FLAKE, please modify your configuration (nh/src/main.rs:46)
---
 nixos/modules/programs/nh.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
index 21ffa5cc17d2..4ad85028561d 100644
--- a/nixos/modules/programs/nh.nix
+++ b/nixos/modules/programs/nh.nix
@@ -77,7 +77,7 @@ in
     environment = lib.mkIf cfg.enable {
       systemPackages = [ cfg.package ];
       variables = lib.mkIf (cfg.flake != null) {
-        FLAKE = cfg.flake;
+        NH_FLAKE = cfg.flake;
       };
     };
 
