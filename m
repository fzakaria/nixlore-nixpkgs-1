From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] nixos/security.pam: remove `with lib;`
Date: Sun, 18 Aug 2024 15:34:20 +0000
Message-ID: <335631.patch.b0d554537c3b@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/b0d554537c3b6dbf96f234490a88202bbdc05983
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/oath.nix | 22 +++++++++-------------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/security/oath.nix b/nixos/modules/security/oath.nix
index 93bdc851117a..acf9440b9b92 100644
--- a/nixos/modules/security/oath.nix
+++ b/nixos/modules/security/oath.nix
@@ -1,32 +1,28 @@
 # This module provides configuration for the OATH PAM modules.
-
 { lib, ... }:
-
-with lib;
-
 {
   options = {
 
     security.pam.oath = {
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Enable the OATH (one-time password) PAM module.
         '';
       };
 
-      digits = mkOption {
-        type = types.enum [ 6 7 8 ];
+      digits = lib.mkOption {
+        type = lib.types.enum [ 6 7 8 ];
         default = 6;
         description = ''
-          Specify the length of the one-time password in number of
+          Specify the lib.length of the one-time password in number of
           digits.
         '';
       };
 
-      window = mkOption {
-        type = types.int;
+      window = lib.mkOption {
+        type = lib.types.int;
         default = 5;
         description = ''
           Specify the number of one-time passwords to check in order
@@ -36,8 +32,8 @@ with lib;
         '';
       };
 
-      usersFile = mkOption {
-        type = types.path;
+      usersFile = lib.mkOption {
+        type = lib.types.path;
         default = "/etc/users.oath";
         description = ''
           Set the path to file where the user's credentials are
