From: "Ayman Bagabas" <ayman.bagabas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazarr: allow overriding package in module
Date: Wed, 14 Aug 2024 02:52:50 +0000
Message-ID: <334521.patch.762a9d42a10f@nixpkgs.nixlore.dev>
In-Reply-To: <334521@nixpkgs.nixlore.dev>
References: <334521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334521/commits/762a9d42a10f6dd135b39af68f817c4ab140b743
X-GitHub-Login: aymanbagabas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bazarr.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
index e81b5d2b736e..0bf326a19386 100644
--- a/nixos/modules/services/misc/bazarr.nix
+++ b/nixos/modules/services/misc/bazarr.nix
@@ -7,6 +7,8 @@ in
     services.bazarr = {
       enable = lib.mkEnableOption "bazarr, a subtitle manager for Sonarr and Radarr";
 
+      package = lib.mkPackageOption pkgs "bazarr" { };
+
       openFirewall = lib.mkOption {
         type = lib.types.bool;
         default = false;
@@ -46,7 +48,7 @@ in
         StateDirectory = "bazarr";
         SyslogIdentifier = "bazarr";
         ExecStart = pkgs.writeShellScript "start-bazarr" ''
-          ${pkgs.bazarr}/bin/bazarr \
+          ${cfg.package}/bin/bazarr \
             --config '/var/lib/${StateDirectory}' \
             --port ${toString cfg.listenPort} \
             --no-update True
