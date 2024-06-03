From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh: introduce enableRecommendedAlgorithms
Date: Mon, 03 Jun 2024 12:13:11 +0000
Message-ID: <316896.patch.75f87b399415@nixpkgs.nixlore.dev>
In-Reply-To: <316896@nixpkgs.nixlore.dev>
References: <316896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316896/commits/75f87b39941587157b6d1f9af8e728a8d9798a0c
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this commit, the default behaviour of services.openssh is
to set the cryptographic algorithms to those recommended by Mozilla
and a blog post.

This option allows users to easily opt-opt ouf of this recommendation and
instead use upstream's defaults.
---
 .../modules/services/networking/ssh/sshd.nix  | 49 +++++++------------
 nixos/tests/openssh.nix                       | 11 ++---
 2 files changed, 21 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index f69a35f0ffed..aa8786f83bf8 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -334,7 +334,15 @@ in
         '';
       };
 
-
+      enableRecommendedAlgorithms = mkEnableOption "recommended cryptographic algorithms" // {
+        default = true;
+        description = ''
+            Uses the lower bound recommended in both
+            <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
+            and
+            <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
+        '';
+      };
 
       settings = mkOption {
         description = "Configuration for `sshd_config(5)`.";
@@ -417,36 +425,22 @@ in
             };
             KexAlgorithms = mkOption {
               type = types.nullOr (types.listOf types.str);
-              default = [
+              default = if cfg.enableRecommendedAlgorithms then [
                 "sntrup761x25519-sha512@openssh.com"
                 "curve25519-sha256"
                 "curve25519-sha256@libssh.org"
                 "diffie-hellman-group-exchange-sha256"
-              ];
-              description = ''
-                Allowed key exchange algorithms
-
-                Uses the lower bound recommended in both
-                <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
-                and
-                <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
-              '';
+              ] else null;
+              description = "Allowed key exchange algorithms";
             };
             Macs = mkOption {
               type = types.nullOr (types.listOf types.str);
-              default = [
+              default = if cfg.enableRecommendedAlgorithms then [
                 "hmac-sha2-512-etm@openssh.com"
                 "hmac-sha2-256-etm@openssh.com"
                 "umac-128-etm@openssh.com"
-              ];
-              description = ''
-                Allowed MACs
-
-                Defaults to recommended settings from both
-                <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
-                and
-                <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
-              '';
+              ] else null;
+              description = "Allowed MACs";
             };
             StrictModes = mkOption {
               type = types.nullOr (types.bool);
@@ -457,22 +451,15 @@ in
             };
             Ciphers = mkOption {
               type = types.nullOr (types.listOf types.str);
-              default = [
+              default = if cfg.enableRecommendedAlgorithms then [
                 "chacha20-poly1305@openssh.com"
                 "aes256-gcm@openssh.com"
                 "aes128-gcm@openssh.com"
                 "aes256-ctr"
                 "aes192-ctr"
                 "aes128-ctr"
-              ];
-              description = ''
-                Allowed ciphers
-
-                Defaults to recommended settings from both
-                <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
-                and
-                <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
-              '';
+              ] else null;
+              description = "Allowed ciphers";
             };
             AllowUsers = mkOption {
               type = with types; nullOr (listOf str);
diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index 3929522a39e7..5b3823f06e5f 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -113,20 +113,15 @@ in {
       {
         services.openssh = {
           enable = true;
+          # Rely on upstream's alg selection: it knows to not use OpenSSL algorithms
+          # when not linked with OpenSSL.
+          enableRecommendedAlgorithms = false;
           package = pkgs.opensshPackages.openssh.override {
             linkOpenssl = false;
           };
           hostKeys = [
             { type = "ed25519"; path = "/etc/ssh/ssh_host_ed25519_key"; }
           ];
-          settings = {
-            # Must not specify the OpenSSL provided algorithms.
-            Ciphers = [ "chacha20-poly1305@openssh.com" ];
-            KexAlgorithms = [
-              "curve25519-sha256"
-              "curve25519-sha256@libssh.org"
-            ];
-          };
         };
         users.users.root.openssh.authorizedKeys.keys = [
           snakeOilEd25519PublicKey
