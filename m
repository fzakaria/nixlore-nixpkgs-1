From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.mailhog: remove unsupported flags from sendmail
Date: Wed, 16 Apr 2025 08:14:21 +0000
Message-ID: <399113.patch.af299f3b4e57@nixpkgs.nixlore.dev>
In-Reply-To: <399113@nixpkgs.nixlore.dev>
References: <399113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399113/commits/af299f3b4e57a05b7bad2c5399a2ae7c8c0bb3e5
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mailhog.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/mailhog.nix b/nixos/tests/mailhog.nix
index 5192e3471e35..b00d318cb416 100644
--- a/nixos/tests/mailhog.nix
+++ b/nixos/tests/mailhog.nix
@@ -20,7 +20,7 @@ import ./make-test-python.nix (
       machine.wait_for_open_port(1025)
       machine.wait_for_open_port(8025)
       # Test sendmail wrapper (this uses smtp, which tests the connection)
-      machine.succeed('printf "To: root@example.com\r\n\r\nthis is the body of the email" | sendmail -t -i -f sender@example.com')
+      machine.succeed('printf "To: root@example.com\r\n\r\nthis is the body of the email" | sendmail -f sender@example.com')
       res = machine.succeed(
           "curl --fail http://localhost:8025/api/v2/messages"
       )
