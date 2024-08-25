From: "Nessdoor" <entropy.overseer@entropic.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/kerberos_server: add the "get-keys" ACL permission
Date: Sun, 25 Aug 2024 18:05:39 +0000
Message-ID: <337306.patch.00a8c125b00c@nixpkgs.nixlore.dev>
In-Reply-To: <337306@nixpkgs.nixlore.dev>
References: <337306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337306/commits/00a8c125b00ce8164b3993be636d4c59fc073597
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/krb5/krb5-conf-format.nix | 11 ++++++++++-
 nixos/modules/services/system/kerberos/mit.nix   |  3 ++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/krb5/krb5-conf-format.nix b/nixos/modules/security/krb5/krb5-conf-format.nix
index 274e1024209d..a17edf1e2e2d 100644
--- a/nixos/modules/security/krb5/krb5-conf-format.nix
+++ b/nixos/modules/security/krb5/krb5-conf-format.nix
@@ -62,15 +62,24 @@ rec {
           };
           access = mkOption {
             type = either (listOf (enum [
+              "all"
               "add"
               "cpw"
               "delete"
+              "get-keys"
               "get"
               "list"
               "modify"
             ])) (enum [ "all" ]);
             default = "all";
-            description = "The changes the principal is allowed to make.";
+            description = ''
+              The changes the principal is allowed to make.
+
+              :::{.important}
+              The "all" permission does not imply the "get-keys" permission. This
+              is consistent with the behavior of both MIT Kerberos and Heimdal.
+              :::
+            '';
           };
           target = mkOption {
             type = str;
diff --git a/nixos/modules/services/system/kerberos/mit.nix b/nixos/modules/services/system/kerberos/mit.nix
index c698468dddee..f1caa92c04df 100644
--- a/nixos/modules/services/system/kerberos/mit.nix
+++ b/nixos/modules/services/system/kerberos/mit.nix
@@ -19,10 +19,11 @@ let
     add = "a";
     cpw = "c";
     delete = "d";
+    get-keys = "e";
     get = "i";
     list = "l";
     modify = "m";
-    all = "*";
+    all = "x";
   };
 
   aclConfigs = lib.pipe cfg.settings.realms [
