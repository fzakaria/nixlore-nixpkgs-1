From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/guix: remove Service.MemoryDenyWriteExecute for GC service
Date: Wed, 13 Dec 2023 16:44:24 +0000
Message-ID: <274014.patch.ccfb083684da@nixpkgs.nixlore.dev>
In-Reply-To: <274014@nixpkgs.nixlore.dev>
References: <274014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274014/commits/ccfb083684da511df45c77cddf6f62e661ec4a6c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guile 3 uses JIT needing write and execute permissions.

(cherry picked from commit 5fb40a5816cae8006558d5ed2bd0219aec4b2c10)
---
 nixos/modules/services/misc/guix/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
index 7b468e7067cc..3e1a212693b9 100644
--- a/nixos/modules/services/misc/guix/default.nix
+++ b/nixos/modules/services/misc/guix/default.nix
@@ -373,7 +373,6 @@ in
         serviceConfig = {
           Type = "oneshot";
 
-          MemoryDenyWriteExecute = true;
           PrivateDevices = true;
           PrivateNetworks = true;
           ProtectControlGroups = true;
