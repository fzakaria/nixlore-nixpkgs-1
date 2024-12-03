From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] linux-rpi*: set isLTS
Date: Tue, 03 Dec 2024 21:56:37 +0000
Message-ID: <361573.patch.4eeb7060ee4c@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573/commits/4eeb7060ee4c9672c9b5a4a3d37366bb9daf5c50
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are based on 6.6.y
---
 pkgs/os-specific/linux/kernel/linux-rpi.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index 4c701e5556a9..15734d92bd57 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -28,6 +28,8 @@ lib.overrideDerivation (buildLinux (args // {
     efiBootStub = false;
   } // (args.features or {});
 
+  isLTS = true;
+
   extraMeta = if (rpiVersion < 3) then {
     platforms = with lib.platforms; arm;
     hydraPlatforms = [];
