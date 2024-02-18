From: "Benjamin Graillot" <graillot@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biboumi: add package option
Date: Sun, 18 Feb 2024 19:58:26 +0000
Message-ID: <289830.patch.28e6e357dbe0@nixpkgs.nixlore.dev>
In-Reply-To: <289830@nixpkgs.nixlore.dev>
References: <289830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289830/commits/28e6e357dbe0b6e0b31418e8fd8d1f1eee35d06a
X-GitHub-Login: esum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/biboumi.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/biboumi.nix b/nixos/modules/services/networking/biboumi.nix
index d44a46b35a29..67f6fc56365b 100644
--- a/nixos/modules/services/networking/biboumi.nix
+++ b/nixos/modules/services/networking/biboumi.nix
@@ -17,6 +17,13 @@ in
     services.biboumi = {
       enable = mkEnableOption (lib.mdDoc "the Biboumi XMPP gateway to IRC");
 
+      package = mkOption {
+        description = lib.mdDoc "The Biboumi package to use";
+        default = pkgs.biboumi;
+        defaultText = literalExpression "pkgs.biboumi";
+        type = types.package;
+      };
+
       settings = mkOption {
         description = lib.mdDoc ''
           See [biboumi 8.5](https://lab.louiz.org/louiz/biboumi/blob/8.5/doc/biboumi.1.rst)
@@ -105,8 +112,8 @@ in
           };
           options.policy_directory = mkOption {
             type = types.path;
-            default = "${pkgs.biboumi}/etc/biboumi";
-            defaultText = literalExpression ''"''${pkgs.biboumi}/etc/biboumi"'';
+            default = "${cfg.package}/etc/biboumi";
+            defaultText = literalExpression ''"''${services.biboumi.package}/etc/biboumi"'';
             description = lib.mdDoc ''
               A directory that should contain the policy files,
               used to customize Botan’s behaviour
@@ -189,7 +196,7 @@ in
           cat ${settingsFile} '${cfg.credentialsFile}' |
           install -m 644 /dev/stdin /run/biboumi/biboumi.cfg
         '')];
-        ExecStart = "${pkgs.biboumi}/bin/biboumi /run/biboumi/biboumi.cfg";
+        ExecStart = "${cfg.package}/bin/biboumi /run/biboumi/biboumi.cfg";
         ExecReload = "${pkgs.coreutils}/bin/kill -USR1 $MAINPID";
         # Firewalls needing opening for output connections can still do that
         # selectively for biboumi with:
