From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/pleroma: fix timeout
Date: Wed, 14 Aug 2024 18:34:46 +0000
Message-ID: <334688.patch.bddd01e49fd4@nixpkgs.nixlore.dev>
In-Reply-To: <334688@nixpkgs.nixlore.dev>
References: <334688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334688/commits/bddd01e49fd4745b86a28e38d5aa7ff982a016e0
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix 'toot login_cli' password enter
- add '--debug' to toot for additional logs
- add wait for '/var/lib/pleroma' to exist
- remove unused 'with pkgs;'
- set 10 minute timeout
---
 nixos/tests/pleroma.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
index 08a01585f877..721f27e8f8c6 100644
--- a/nixos/tests/pleroma.nix
+++ b/nixos/tests/pleroma.nix
@@ -32,7 +32,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
     # system one. Overriding this pretty bad default behaviour.
     export REQUESTS_CA_BUNDLE=/etc/ssl/certs/ca-certificates.crt
 
-    echo "jamy-password" | toot login_cli -i "pleroma.nixos.test" -e "jamy@nixos.test"
+    toot --debug login_cli -i "pleroma.nixos.test" -e "jamy@nixos.test" -p "jamy-password"
     echo "Login OK"
 
     # Send a toot then verify it's part of the public timeline
@@ -182,7 +182,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
     client = { nodes, pkgs, config, ... }: {
       security.pki.certificateFiles = [ "${tls-cert}/cert.pem" ];
       networking.extraHosts = hosts nodes;
-      environment.systemPackages = with pkgs; [
+      environment.systemPackages = [
         pkgs.toot
         send-toot
       ];
@@ -191,7 +191,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
       security.pki.certificateFiles = [ "${tls-cert}/cert.pem" ];
       networking.extraHosts = hosts nodes;
       networking.firewall.enable = false;
-      environment.systemPackages = with pkgs; [
+      environment.systemPackages = [
         provision-db
         provision-secrets
         provision-user
@@ -245,10 +245,13 @@ import ./make-test-python.nix ({ pkgs, ... }:
   testScript = { nodes, ... }: ''
     pleroma.wait_for_unit("postgresql.service")
     pleroma.succeed("provision-db")
+    pleroma.wait_for_file("/var/lib/pleroma")
     pleroma.succeed("provision-secrets")
     pleroma.systemctl("restart pleroma.service")
     pleroma.wait_for_unit("pleroma.service")
     pleroma.succeed("provision-user")
     client.succeed("send-toot")
   '';
+
+  meta.timeout = 600;
 })
