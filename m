From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/userborn: create passwordFilesLocation before userborn run if not /etc
Date: Sun, 22 Dec 2024 08:08:25 +0000
Message-ID: <367323.patch.4919e4cd1c5d@nixpkgs.nixlore.dev>
In-Reply-To: <367323@nixpkgs.nixlore.dev>
References: <367323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367323/commits/4919e4cd1c5d40e66697e8ecc5a21770e2d8add7
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/userborn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index bd3f2175b128..4d72229573ee 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -141,7 +141,7 @@ in
           ExecStart = "${lib.getExe cfg.package} ${userbornConfigJson} ${cfg.passwordFilesLocation}";
 
           ExecStartPre = lib.mkMerge [
-            (lib.mkIf (!config.system.etc.overlay.mutable) [
+            (lib.mkIf (cfg.passwordFilesLocation != "/etc") [
               "${pkgs.coreutils}/bin/mkdir -p ${cfg.passwordFilesLocation}"
             ])
 
