From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/guix: remove Service.MemoryDenyWriteExecute for GC service
Date: Tue, 12 Dec 2023 02:41:52 +0000
Message-ID: <273698.patch.5fb40a5816ca@nixpkgs.nixlore.dev>
In-Reply-To: <273698@nixpkgs.nixlore.dev>
References: <273698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273698/commits/5fb40a5816cae8006558d5ed2bd0219aec4b2c10
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guile 3 uses JIT needing write and execute permissions.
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
