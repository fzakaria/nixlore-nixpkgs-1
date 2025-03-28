From: "n" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] nulled default package to keep the default behaviour intact
Date: Fri, 28 Mar 2025 15:17:04 +0000
Message-ID: <394028.patch.fe443817b830@nixpkgs.nixlore.dev>
In-Reply-To: <394028@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028/commits/fe443817b830f0198ba819137e445d9776bfa385
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/chromium.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 6a7d69fbde9d..c1f7e256f49f 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -25,8 +25,8 @@ in
       enable = lib.mkEnableOption "{command}`chromium` policies";
 
       package = lib.mkOption {
-        type = lib.types.package;
-        default = pkgs.chromium;
+        type = types.nullOr lib.types.package;
+        default = null;
         description = "Chromium package to install, `programs.chromium.enable` must be `true`.";
         defaultText = lib.literalExpression "pkgs.chromium";
         relatedPackages = [
