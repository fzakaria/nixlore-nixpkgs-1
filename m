From: "nuko" <nuko@shimeji.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/komga: use lib.getExe
Date: Fri, 01 Mar 2024 02:19:20 +0000
Message-ID: <292477.patch.636584b3ff55@nixpkgs.nixlore.dev>
In-Reply-To: <292477@nixpkgs.nixlore.dev>
References: <292477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292477/commits/636584b3ff55e7d2e6e80fef43e5e4644c1d09ef
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/komga.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/komga.nix b/nixos/modules/services/web-apps/komga.nix
index 68466c125d30..d7ab2a9e612e 100644
--- a/nixos/modules/services/web-apps/komga.nix
+++ b/nixos/modules/services/web-apps/komga.nix
@@ -49,7 +49,7 @@ in
 
   config =
     let
-      inherit (lib) mkIf;
+      inherit (lib) mkIf getExe;
     in
     mkIf cfg.enable {
 
@@ -84,7 +84,7 @@ in
 
           Type = "simple";
           Restart = "on-failure";
-          ExecStart = "${pkgs.komga}/bin/komga";
+          ExecStart = getExe pkgs.komga;
 
           StateDirectory = mkIf (cfg.stateDir == "/var/lib/komga") "komga";
 
