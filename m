From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tests/acme: check consistent account hash
Date: Wed, 07 Feb 2024 14:00:27 +0000
Message-ID: <286999.patch.3f209044980b@nixpkgs.nixlore.dev>
In-Reply-To: <286999@nixpkgs.nixlore.dev>
References: <286999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286999/commits/3f209044980b0ae58a17c3f03c2f5b696c1cdfd2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/acme.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index 272782dc2f62..a857b098bdad 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -535,6 +535,12 @@ in {
           check_fullchain(webserver, "http.example.test")
           check_issuer(webserver, "http.example.test", "pebble")
 
+      # Perform account hash test
+      with subtest("Assert that account hash didn't unexpected change"):
+          hash = webserver.succeed("ls /var/lib/acme/.lego/accounts/")
+          print("Account hash: " + hash)
+          assert hash.strip() == "d590213ed52603e9128d"
+
       # Perform renewal test
       with subtest("Can renew certificates when they expire"):
           hash = webserver.succeed("sha256sum /var/lib/acme/http.example.test/cert.pem")
