From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shairport-sync: add package option
Date: Sat, 16 Nov 2024 09:28:20 +0000
Message-ID: <356417.patch.ad01009efb38@nixpkgs.nixlore.dev>
In-Reply-To: <356417@nixpkgs.nixlore.dev>
References: <356417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356417/commits/ad01009efb381c64d312dc201f660ea862708289
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 697fa78c9a24e8272549a9767de45cec28093b20)
---
 nixos/modules/services/networking/shairport-sync.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
index df7e143bb41f..43363185469d 100644
--- a/nixos/modules/services/networking/shairport-sync.nix
+++ b/nixos/modules/services/networking/shairport-sync.nix
@@ -27,6 +27,8 @@ in
         '';
       };
 
+      package = lib.options.mkPackageOption pkgs "shairport-sync" { };
+
       arguments = mkOption {
         type = types.str;
         default = "-v -o pa";
@@ -100,12 +102,12 @@ in
         serviceConfig = {
           User = cfg.user;
           Group = cfg.group;
-          ExecStart = "${pkgs.shairport-sync}/bin/shairport-sync ${cfg.arguments}";
+          ExecStart = "${lib.getExe cfg.package} ${cfg.arguments}";
           RuntimeDirectory = "shairport-sync";
         };
       };
 
-    environment.systemPackages = [ pkgs.shairport-sync ];
+    environment.systemPackages = [ cfg.package ];
 
   };
 
