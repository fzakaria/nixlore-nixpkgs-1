From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shairport-sync: add package option
Date: Thu, 14 Nov 2024 19:55:23 +0000
Message-ID: <355985.patch.697fa78c9a24@nixpkgs.nixlore.dev>
In-Reply-To: <355985@nixpkgs.nixlore.dev>
References: <355985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355985/commits/697fa78c9a24e8272549a9767de45cec28093b20
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
