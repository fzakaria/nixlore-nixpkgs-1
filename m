From: "n" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] removing types.nullOr
Date: Fri, 28 Mar 2025 15:17:05 +0000
Message-ID: <394028.patch.8dee15f8ab46@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028/commits/8dee15f8ab464fd6fed22700ce88083186d8ceeb
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/chromium.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index c1f7e256f49f..6ebfdb74872d 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -25,7 +25,7 @@ in
       enable = lib.mkEnableOption "{command}`chromium` policies";
 
       package = lib.mkOption {
-        type = types.nullOr lib.types.package;
+        type = lib.types.package;
         default = null;
         description = "Chromium package to install, `programs.chromium.enable` must be `true`.";
         defaultText = lib.literalExpression "pkgs.chromium";
