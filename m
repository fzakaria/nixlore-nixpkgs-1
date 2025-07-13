From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/postsrsd: add package option, migrate enable option
Date: Sun, 13 Jul 2025 23:23:39 +0000
Message-ID: <424954.patch.c915f104b0c8@nixpkgs.nixlore.dev>
In-Reply-To: <424954@nixpkgs.nixlore.dev>
References: <424954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424954/commits/c915f104b0c8f231855a451d71678085ca9eab01
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/postsrsd.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
index f790403864f5..b264d17a1911 100644
--- a/nixos/modules/services/mail/postsrsd.nix
+++ b/nixos/modules/services/mail/postsrsd.nix
@@ -18,6 +18,8 @@ let
     isPath
     isString
     isList
+    mkEnableOption
+    mkPackageOption
     mkRemovedOptionModule
     mkRenamedOptionModule
     ;
@@ -81,11 +83,9 @@ in
 
   options = {
     services.postsrsd = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Whether to enable the postsrsd SRS server for Postfix.";
-      };
+      enable = mkEnableOption "the postsrsd SRS server for Postfix.";
+
+      package = mkPackageOption pkgs "postsrsd" { };
 
       secretsFile = lib.mkOption {
         type = lib.types.path;
@@ -207,7 +207,7 @@ in
         description = ''
           Configuration options for the postsrsd.conf file.
 
-          See the [example configuration](https://github.com/roehling/postsrsd/blob/main/doc/postsrsd.conf) for possible values.
+          See the [example configuration](https://github.com/roehling/postsrsd/blob/${cfg.package.version}/doc/postsrsd.conf) for possible values.
         '';
       };
 
@@ -293,7 +293,7 @@ in
 
         serviceConfig = {
           ExecStart = utils.escapeSystemdExecArgs [
-            (lib.getExe pkgs.postsrsd)
+            (lib.getExe cfg.package)
             "-C"
             "/etc/postsrsd.conf"
           ];
@@ -343,4 +343,7 @@ in
       };
     })
   ];
+
+  # package version referenced in option documentation
+  meta.buildDocsInSandbox = false;
 }
