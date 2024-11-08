From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/acme: wait for server to run before starting the target
Date: Fri, 08 Nov 2024 22:58:15 +0000
Message-ID: <354629.patch.c8fd06c3b235@nixpkgs.nixlore.dev>
In-Reply-To: <354629@nixpkgs.nixlore.dev>
References: <354629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354629/commits/c8fd06c3b23554bddf54148244bc3ef81aefba52
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really an ordering issue in the ACME module itself,
but while we think of how to fix it, this should at least unflake
the tests.
---
 nixos/tests/acme.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index c6adc6e55052..308032cccc45 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -747,6 +747,7 @@ in {
           with subtest("Can remove an alias from a domain + cert is updated"):
               test_alias = f"{server}-{domains[0]}-alias.example.test"
               switch_to(webserver, f"{server}_remove_alias")
+              wait_for_server()
               start_and_wait(webserver, f"acme-finished-{test_domain}.target")
               wait_for_server()
               check_connection(client, test_domain)
