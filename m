From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/29] Changed int to uint
Date: Fri, 26 Apr 2024 21:49:09 +0000
Message-ID: <307074.patch.64b8de4b08e2@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/64b8de4b08e2ce67e4055c10f5951b7a2d37829d
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/temp-throttle.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/temp-throttle.nix b/nixos/modules/hardware/temp-throttle.nix
index 91a97e732d92..b0c4c3d8c5a7 100644
--- a/nixos/modules/hardware/temp-throttle.nix
+++ b/nixos/modules/hardware/temp-throttle.nix
@@ -19,20 +19,18 @@ in {
     mkOption = lib.mkOption;
     nullOr = lib.types.nullOr;
     str = lib.types.str;
-    int = lib.types.int;
+#    int = lib.types.int;
     uint = lib.types.ints.unsigned;
   in {
     enable = lib.mkEnableOption "Whether to enable temp-throttle service";
     package = lib.mkPackageOption pkgs "temp-throttle" { };
     max_temp = mkOption {
       type = uint;
-#      type = int;
       default = 80;
       description = "Maximum desired temperature in Celcius";
     };
     interval = mkOption {
       type = uint;
-#      type = int;
       default = 3;
       description = "Seconds between checking temperature. Default 3";
     };
