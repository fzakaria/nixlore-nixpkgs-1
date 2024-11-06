From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amdvlk: don't set "amdgpu" xserver driver
Date: Wed, 06 Nov 2024 11:05:54 +0000
Message-ID: <353992.patch.b924b0d1b371@nixpkgs.nixlore.dev>
In-Reply-To: <353992@nixpkgs.nixlore.dev>
References: <353992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353992/commits/b924b0d1b37170f9c1fdf94418fe39c638f5e1fa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not related and this should never have been in the module in the first place.
Probably got in during a rebase.

(cherry picked from commit 5473874d08c900b27b08d2b8993fbc72e856996c)
---
 nixos/modules/services/hardware/amdvlk.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/hardware/amdvlk.nix b/nixos/modules/services/hardware/amdvlk.nix
index 20879f2f21b4..94dd6ecdeee8 100644
--- a/nixos/modules/services/hardware/amdvlk.nix
+++ b/nixos/modules/services/hardware/amdvlk.nix
@@ -39,8 +39,6 @@ in {
       extraPackages32 = [ cfg.support32Bit.package ];
     };
 
-    services.xserver.videoDrivers = [ "amdgpu" ];
-
     environment.sessionVariables = lib.mkIf cfg.supportExperimental.enable {
       AMDVLK_ENABLE_DEVELOPING_EXT = "all";
     };
