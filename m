From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] nixos/vector: remove with lib;
Date: Tue, 09 Jul 2024 21:02:50 +0000
Message-ID: <325936.patch.63b78b5d73f6@nixpkgs.nixlore.dev>
In-Reply-To: <325936@nixpkgs.nixlore.dev>
References: <325936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325936/commits/63b78b5d73f6b29136f7f2a099fa33894314d961
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/vector.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/logging/vector.nix b/nixos/modules/services/logging/vector.nix
index 129a38b1d20f..c1b8621ec0d5 100644
--- a/nixos/modules/services/logging/vector.nix
+++ b/nixos/modules/services/logging/vector.nix
@@ -1,7 +1,7 @@
 { config, lib, pkgs, ... }:
 
-with lib;
 let cfg = config.services.vector;
+inherit (lib) mkEnableOption mkPackageOption mkOption types mkIf getExe;
 
 in
 {
