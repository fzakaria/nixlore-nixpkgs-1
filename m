From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/userborn: explictly check that stage1 systemd is enabled
Date: Fri, 04 Oct 2024 10:44:59 +0000
Message-ID: <346402.patch.15999cc444f7@nixpkgs.nixlore.dev>
In-Reply-To: <346402@nixpkgs.nixlore.dev>
References: <346402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346402/commits/15999cc444f774922c062352be08334785ca6883
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

other parts of the ecosystem run after the user activation script to set
up permissions. They now instead need to run after the
systemd-sysusers.service, which they commonly only do if stage1 systemd
is enabled.
Since all the tests currently enable stage1 systemd, this now explicitly
enforce that users have this set.
---
 nixos/modules/services/system/userborn.nix | 4 ++++
 nixos/tests/userborn-immutable-users.nix   | 1 +
 nixos/tests/userborn-mutable-users.nix     | 1 +
 nixos/tests/userborn.nix                   | 1 +
 4 files changed, 7 insertions(+)

diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index 07e8be34266e..92421337f7ee 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -74,6 +74,10 @@ in
   config = lib.mkIf cfg.enable {
 
     assertions = [
+      {
+        assertion = config.boot.initrd.systemd.enable;
+        message = "`services.userborn.enable = true` requires `config.boot.initrd.systemd.enable = true`";
+      }
       {
         assertion = !(config.systemd.sysusers.enable && cfg.enable);
         message = "You cannot use systemd-sysusers and Userborn at the same time";
diff --git a/nixos/tests/userborn-immutable-users.nix b/nixos/tests/userborn-immutable-users.nix
index 887d2d312eb7..e37ca62544e1 100644
--- a/nixos/tests/userborn-immutable-users.nix
+++ b/nixos/tests/userborn-immutable-users.nix
@@ -6,6 +6,7 @@ let
   common = {
     services.userborn.enable = true;
     users.mutableUsers = false;
+    boot.initrd.systemd.enable = true;
   };
 in
 
diff --git a/nixos/tests/userborn-mutable-users.nix b/nixos/tests/userborn-mutable-users.nix
index e2b9c3df4953..a36f9b74e1cb 100644
--- a/nixos/tests/userborn-mutable-users.nix
+++ b/nixos/tests/userborn-mutable-users.nix
@@ -5,6 +5,7 @@ let
 
   common = {
     services.userborn.enable = true;
+    boot.initrd.systemd.enable = true;
     users.mutableUsers = true;
   };
 in
diff --git a/nixos/tests/userborn.nix b/nixos/tests/userborn.nix
index 2c4f44b93ca5..414458bbee5a 100644
--- a/nixos/tests/userborn.nix
+++ b/nixos/tests/userborn.nix
@@ -22,6 +22,7 @@ in
 
   nodes.machine = {
     services.userborn.enable = true;
+    boot.initrd.systemd.enable = true;
 
     # Read this password file at runtime from outside the Nix store.
     environment.etc."rootpw.secret".text = rootHashedPasswordFile;
