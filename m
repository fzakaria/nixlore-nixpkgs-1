From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/amdvlk: don't set "amdgpu" xserver driver
Date: Wed, 06 Nov 2024 10:37:02 +0000
Message-ID: <353987.patch.5473874d08c9@nixpkgs.nixlore.dev>
In-Reply-To: <353987@nixpkgs.nixlore.dev>
References: <353987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353987/commits/5473874d08c900b27b08d2b8993fbc72e856996c
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not related and this should never have been in the module in the first place.
Probably got in during a rebase.
---
 nixos/modules/services/hardware/amdvlk.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/hardware/amdvlk.nix b/nixos/modules/services/hardware/amdvlk.nix
index 32d6fb3be21d..e2fd91811d01 100644
--- a/nixos/modules/services/hardware/amdvlk.nix
+++ b/nixos/modules/services/hardware/amdvlk.nix
@@ -37,8 +37,6 @@ in {
       extraPackages32 = [ cfg.support32Bit.package ];
     };
 
-    services.xserver.videoDrivers = [ "amdgpu" ];
-
     environment.sessionVariables = lib.mkIf cfg.supportExperimental.enable {
       AMDVLK_ENABLE_DEVELOPING_EXT = "all";
     };
