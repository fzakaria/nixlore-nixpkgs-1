From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/step-ca: Added certbot test case
Date: Mon, 03 Jun 2024 11:24:07 +0000
Message-ID: <316882.patch.63c4b1018808@nixpkgs.nixlore.dev>
In-Reply-To: <316882@nixpkgs.nixlore.dev>
References: <316882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316882/commits/63c4b1018808ce67ab5c6dc69a2bf1f28b28afb0
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/step-ca.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/tests/step-ca.nix b/nixos/tests/step-ca.nix
index 184c35f6b85c..8285f7450c20 100644
--- a/nixos/tests/step-ca.nix
+++ b/nixos/tests/step-ca.nix
@@ -80,6 +80,15 @@ import ./make-test-python.nix ({ pkgs, ... }:
             };
           };
 
+        caclientcertbot =
+          { config, pkgs, ... }: {
+            security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
+
+            networking.firewall.allowedTCPPorts = [ 80 443 ];
+
+            environment.systemPackages = [ pkgs.certbot pkgs.step-cli ];
+          };
+
         catester = { config, pkgs, ... }: {
           security.pki.certificateFiles = [ "${test-certificates}/root_ca.crt" ];
         };
@@ -96,5 +105,10 @@ import ./make-test-python.nix ({ pkgs, ... }:
 
         caclientcaddy.wait_for_unit("caddy.service")
         catester.succeed("curl https://caclientcaddy/ | grep \"Welcome to Caddy!\"")
+
+        caclientcertbot.wait_until_succeeds("REQUESTS_CA_BUNDLE=${test-certificates}/root_ca.crt certbot certonly --agree-tos --email certbot@example.org -n --standalone -d caclientcertbot --server https://caserver:8443/acme/acme/directory")
+        caclientcertbot.wait_for_file("/etc/letsencrypt/live/caclientcertbot/fullchain.pem")
+        caclientcertbot.succeed("step certificate inspect /etc/letsencrypt/live/caclientcertbot/fullchain.pem | grep 'Issuer: CN=Example Intermediate CA 1'")
+        caclientcertbot.succeed("step certificate verify /etc/letsencrypt/live/caclientcertbot/fullchain.pem")
       '';
   })
