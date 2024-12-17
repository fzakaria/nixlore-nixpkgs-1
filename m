From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] linux/common-config: don't set PM_TRACE
Date: Tue, 17 Dec 2024 21:40:11 +0000
Message-ID: <366004.patch.88439df95296@nixpkgs.nixlore.dev>
In-Reply-To: <366004@nixpkgs.nixlore.dev>
References: <366004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366004/commits/88439df95296de9a1b29777d55e4f5acec47172d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an internal option that isn't asked about.  All this line does
is produce a warning on architectures that
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index ca4dd7f8c87d..87ebea85695f 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1083,7 +1083,6 @@ let
         BLK_DEV_INITRD = yes;
 
         # Allows debugging systems that get stuck during suspend/resume
-        PM_TRACE = yes;
         PM_TRACE_RTC = lib.mkIf stdenv.hostPlatform.isx86 yes;
 
         ACCESSIBILITY = yes; # Accessibility support
