From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sysusers: respect per user `.enable`
Date: Sun, 09 Mar 2025 22:49:21 +0000
Message-ID: <388551.patch.2c836c505458@nixpkgs.nixlore.dev>
In-Reply-To: <388551@nixpkgs.nixlore.dev>
References: <388551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388551/commits/2c836c505458bf465f1495156a4fd163963262d4
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/sysusers.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/sysusers.nix b/nixos/modules/system/boot/systemd/sysusers.nix
index d7b700f5748c..083b14d6e701 100644
--- a/nixos/modules/system/boot/systemd/sysusers.nix
+++ b/nixos/modules/system/boot/systemd/sysusers.nix
@@ -11,7 +11,7 @@ let
   cfg = config.systemd.sysusers;
   userCfg = config.users;
 
-  systemUsers = lib.filterAttrs (_username: opts: !opts.isNormalUser) userCfg.users;
+  systemUsers = lib.filterAttrs (_username: opts: opts.enable && !opts.isNormalUser) userCfg.users;
 
   sysusersConfig = pkgs.writeTextDir "00-nixos.conf" ''
     # Type Name ID GECOS Home directory Shell
@@ -89,7 +89,7 @@ in
         }
       ]
       ++ (lib.mapAttrsToList (username: opts: {
-        assertion = !opts.isNormalUser;
+        assertion = opts.enable -> !opts.isNormalUser;
         message = "${username} is a normal user. systemd-sysusers doesn't create normal users, only system users.";
       }) userCfg.users)
       ++ lib.mapAttrsToList (username: opts: {
