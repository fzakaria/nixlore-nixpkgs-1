From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Mon, 03 Jun 2024 14:34:32 +0000
Message-ID: <316934.patch.d09182222cea@nixpkgs.nixlore.dev>
In-Reply-To: <316934@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934/commits/d09182222cea18cda7c5179274e8f7e0b858d013
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardening SSH algorithms, which typically means dropping
all-but-the-strongest is of questionable value, given SSH's downgrade
protection[0]. We pay in compatibility, and maintenance.

Further, as noted in
https://github.com/NixOS/nixpkgs/pull/172393/files#r871727289 , both
the guidelines that we follow have not been updated in years.

The costs of having/maintaining these defaults:

* The burden of having a larger module that deviates from
upstream. We've slowly been reducing the upstream diff, to reduce
maintenance burden.
* Difficult for users to opt-out of these defaults. For example, when
using a "no OpenSSL" build of OpenSSH, having these defaults means
having to manually overriding NixOS's defaults. Upstream's defaults,
meanwhile, gracefully only use available algorithms, if OpenSSL is not
linked.
    * For users seeking to reduce attack surfaces that are fortunate
    enough to only have modern clients, they could choose to use
    `pkgs.opensshPackages.openssh.override { linkOpenssl = false; }`,
    which only supports chacha20-poly1305 and curve25519-sha256.
* https://github.com/NixOS/nixpkgs/pull/231165 unexpectedly broke some
clients.
* The time in discussing/reviewing these defaults.
* Anecdotally, a friend trying NixOS for the first time with a
ssh_config supporting only ecdh-* key exchanges was unable to SSH in
after install.

There's a certain level of enjoyment that comes from researching and
selecting a favourite suite of ciphers, but as a distro, it's not our
core competancy, and best left for upstream who are active in
advances/attacks/compatibility.

0. https://eprint.iacr.org/2016/072.pdf
---
 .../manual/release-notes/rl-2411.section.md   |  3 ++
 .../modules/services/networking/ssh/sshd.nix  | 49 +++----------------
 nixos/modules/system/boot/initrd-ssh.nix      | 10 ++--
 nixos/tests/openssh.nix                       |  8 ---
 nixos/tests/ssh-audit.nix                     | 16 +++++-
 5 files changed, 31 insertions(+), 55 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 1b4f52c720db..0a0cc974e470 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -19,6 +19,9 @@
 - `openssh` and `openssh_hpn` are now compiled without Kerberos 5 / GSSAPI support in an effort to reduce the attack surface of the components for the majority of users. Users needing this support can
   use the new `opensshWithKerberos` and `openssh_hpnWithKerberos` flavors (e.g. `programs.ssh.package = pkgs.openssh_gssapi`).
 
+- The `openssh` module now uses upstream's default cryptographic algorithms, in an effort to reduce
+  required maintenance.
+
 - `nvimpager` was updated to version 0.13.0, which changes the order of user and
   nvimpager settings: user commands in `-c` and `--cmd` now override the
   respective default settings because they are executed later.
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 1e4e34a4f167..a965d740fe81 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -417,36 +417,13 @@ in
             };
             KexAlgorithms = mkOption {
               type = types.nullOr (types.listOf types.str);
-              default = [
-                "sntrup761x25519-sha512@openssh.com"
-                "curve25519-sha256"
-                "curve25519-sha256@libssh.org"
-                "diffie-hellman-group-exchange-sha256"
-              ];
-              description = ''
-                Allowed key exchange algorithms
-
-                Uses the lower bound recommended in both
-                <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
-                and
-                <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
-              '';
+              default = null;
+              description = "Allowed key exchange algorithms. `null` uses upstream's default.";
             };
             Macs = mkOption {
               type = types.nullOr (types.listOf types.str);
-              default = [
-                "hmac-sha2-512-etm@openssh.com"
-                "hmac-sha2-256-etm@openssh.com"
-                "umac-128-etm@openssh.com"
-              ];
-              description = ''
-                Allowed MACs
-
-                Defaults to recommended settings from both
-                <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
-                and
-                <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
-              '';
+              default = null;
+              description = "Allowed MACs. `null` uses upstream's default.";
             };
             StrictModes = mkOption {
               type = types.nullOr (types.bool);
@@ -457,22 +434,8 @@ in
             };
             Ciphers = mkOption {
               type = types.nullOr (types.listOf types.str);
-              default = [
-                "chacha20-poly1305@openssh.com"
-                "aes256-gcm@openssh.com"
-                "aes128-gcm@openssh.com"
-                "aes256-ctr"
-                "aes192-ctr"
-                "aes128-ctr"
-              ];
-              description = ''
-                Allowed ciphers
-
-                Defaults to recommended settings from both
-                <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
-                and
-                <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
-              '';
+              default = null;
+              description = "Allowed ciphers. `null` uses upstream's default.";
             };
             AllowUsers = mkOption {
               type = with types; nullOr (listOf str);
diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
index 9ce5a85b4f07..69898bc944de 100644
--- a/nixos/modules/system/boot/initrd-ssh.nix
+++ b/nixos/modules/system/boot/initrd-ssh.nix
@@ -150,9 +150,13 @@ in
         HostKey ${initrdKeyPath path}
       '')}
 
-      KexAlgorithms ${concatStringsSep "," sshdCfg.settings.KexAlgorithms}
-      Ciphers ${concatStringsSep "," sshdCfg.settings.Ciphers}
-      MACs ${concatStringsSep "," sshdCfg.settings.Macs}
+      '' + lib.optionalString (sshdCfg.settings.KexAlgorithms != null) ''
+        KexAlgorithms ${concatStringsSep "," sshdCfg.settings.KexAlgorithms}
+      '' + lib.optionalString (sshdCfg.settings.Ciphers != null) ''
+        Ciphers ${concatStringsSep "," sshdCfg.settings.Ciphers}
+      '' + lib.optionalString (sshdCfg.settings.Macs != null) ''
+        MACs ${concatStringsSep "," sshdCfg.settings.Macs}
+      '' + ''
 
       LogLevel ${sshdCfg.settings.LogLevel}
 
diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index 3929522a39e7..8e0c046a84d9 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -119,14 +119,6 @@ in {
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
diff --git a/nixos/tests/ssh-audit.nix b/nixos/tests/ssh-audit.nix
index 25772aba3ea0..153445939bac 100644
--- a/nixos/tests/ssh-audit.nix
+++ b/nixos/tests/ssh-audit.nix
@@ -13,7 +13,21 @@ import ./make-test-python.nix (
         networking.firewall.allowedTCPPorts = [
           sshAuditPort
         ];
-        services.openssh.enable = true;
+        services.openssh = {
+          enable = true;
+          settings = {
+            # An arbitrary minimum that passes ssh-audit.
+            KexAlgorithms = [
+              "curve25519-sha256"
+            ];
+            Ciphers = [
+              "chacha20-poly1305@openssh.com"
+            ];
+            Macs = [
+              "hmac-sha2-512-etm@openssh.com"
+            ];
+          };
+        };
         users.users."${sshUsername}" = {
           isNormalUser = true;
           openssh.authorizedKeys.keys = [
