From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/step-ca: Avoid race-condition in tests with wait_until_succeeds instead
Date: Mon, 03 Jun 2024 11:24:08 +0000
Message-ID: <316882.patch.d93d663935cb@nixpkgs.nixlore.dev>
In-Reply-To: <316882@nixpkgs.nixlore.dev>
References: <316882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316882/commits/d93d663935cbd656056b816e9a28bef7954231aa
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/step-ca.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/step-ca.nix b/nixos/tests/step-ca.nix
index 8285f7450c20..bf30f9097448 100644
--- a/nixos/tests/step-ca.nix
+++ b/nixos/tests/step-ca.nix
@@ -101,10 +101,10 @@ import ./make-test-python.nix ({ pkgs, ... }:
         caserver.wait_until_succeeds("journalctl -o cat -u step-ca.service | grep '${pkgs.step-ca.version}'")
 
         caclient.wait_for_unit("acme-finished-caclient.target")
-        catester.succeed("curl https://caclient/ | grep \"Welcome to nginx!\"")
+        catester.wait_until_succeeds("curl https://caclient/ | grep \"Welcome to nginx!\"")
 
         caclientcaddy.wait_for_unit("caddy.service")
-        catester.succeed("curl https://caclientcaddy/ | grep \"Welcome to Caddy!\"")
+        catester.wait_until_succeeds("curl https://caclientcaddy/ | grep \"Welcome to Caddy!\"")
 
         caclientcertbot.wait_until_succeeds("REQUESTS_CA_BUNDLE=${test-certificates}/root_ca.crt certbot certonly --agree-tos --email certbot@example.org -n --standalone -d caclientcertbot --server https://caserver:8443/acme/acme/directory")
         caclientcertbot.wait_for_file("/etc/letsencrypt/live/caclientcertbot/fullchain.pem")
