From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/testing/meta.nix: lib.mkOption -> mkOption
Date: Fri, 09 May 2025 14:19:59 +0000
Message-ID: <405599.patch.0433bf6a907a@nixpkgs.nixlore.dev>
In-Reply-To: <405599@nixpkgs.nixlore.dev>
References: <405599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405599/commits/0433bf6a907a7ab77478ea7431af4ee29e47b695
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/meta.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/lib/testing/meta.nix b/nixos/lib/testing/meta.nix
index d5c6de3e1e5c..b1c59f325cd9 100644
--- a/nixos/lib/testing/meta.nix
+++ b/nixos/lib/testing/meta.nix
@@ -4,7 +4,7 @@ let
 in
 {
   options = {
-    meta = lib.mkOption {
+    meta = mkOption {
       description = ''
         The [`meta`](https://nixos.org/manual/nixpkgs/stable/#chap-meta) attributes that will be set on the returned derivations.
 
@@ -15,35 +15,35 @@ in
         { config, ... }:
         {
           options = {
-            maintainers = lib.mkOption {
+            maintainers = mkOption {
               type = types.listOf types.raw;
               default = [ ];
               description = ''
                 The [list of maintainers](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers) for this test.
               '';
             };
-            timeout = lib.mkOption {
+            timeout = mkOption {
               type = types.nullOr types.int;
               default = 3600; # 1 hour
               description = ''
                 The [{option}`test`](#test-opt-test)'s [`meta.timeout`](https://nixos.org/manual/nixpkgs/stable/#var-meta-timeout) in seconds.
               '';
             };
-            broken = lib.mkOption {
+            broken = mkOption {
               type = types.bool;
               default = false;
               description = ''
                 Sets the [`meta.broken`](https://nixos.org/manual/nixpkgs/stable/#var-meta-broken) attribute on the [{option}`test`](#test-opt-test) derivation.
               '';
             };
-            platforms = lib.mkOption {
+            platforms = mkOption {
               type = types.listOf types.raw;
               default = lib.platforms.linux ++ lib.platforms.darwin;
               description = ''
                 Sets the [`meta.platforms`](https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms) attribute on the [{option}`test`](#test-opt-test) derivation.
               '';
             };
-            hydraPlatforms = lib.mkOption {
+            hydraPlatforms = mkOption {
               type = types.listOf types.raw;
               default = config.platforms;
               defaultText = literalExpression "meta.platforms";
