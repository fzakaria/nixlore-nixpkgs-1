From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/biboumi: expose package for overriding
Date: Sun, 15 Dec 2024 11:41:51 +0000
Message-ID: <365342.patch.6900d0cf3eae@nixpkgs.nixlore.dev>
In-Reply-To: <365342@nixpkgs.nixlore.dev>
References: <365342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365342/commits/6900d0cf3eae266b3dc1dc2e88f09de3f3eb3f4a
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/biboumi.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/biboumi.nix b/nixos/modules/services/networking/biboumi.nix
index c9259cf82ccb..75591e3109bc 100644
--- a/nixos/modules/services/networking/biboumi.nix
+++ b/nixos/modules/services/networking/biboumi.nix
@@ -22,6 +22,8 @@ in
     services.biboumi = {
       enable = lib.mkEnableOption "the Biboumi XMPP gateway to IRC";
 
+      package = lib.mkPackageOption pkgs "biboumi" { };
+
       settings = lib.mkOption {
         description = ''
           See [biboumi 8.5](https://lab.louiz.org/louiz/biboumi/blob/8.5/doc/biboumi.1.rst)
@@ -118,7 +120,7 @@ in
           };
           options.policy_directory = lib.mkOption {
             type = lib.types.path;
-            default = "${pkgs.biboumi}/etc/biboumi";
+            default = "${cfg.package}/etc/biboumi";
             defaultText = lib.literalExpression ''"''${pkgs.biboumi}/etc/biboumi"'';
             description = ''
               A directory that should contain the policy files,
@@ -208,7 +210,7 @@ in
             ''
           )
         ];
-        ExecStart = "${pkgs.biboumi}/bin/biboumi /run/biboumi/biboumi.cfg";
+        ExecStart = "${lib.getExe cfg.package} /run/biboumi/biboumi.cfg";
         ExecReload = "${pkgs.coreutils}/bin/kill -USR1 $MAINPID";
         # Firewalls needing opening for output connections can still do that
         # selectively for biboumi with:
