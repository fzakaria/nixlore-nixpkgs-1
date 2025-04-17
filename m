From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.mailhog: reenable the flags
Date: Thu, 17 Apr 2025 12:58:19 +0000
Message-ID: <399461.patch.6b2d2f7549d3@nixpkgs.nixlore.dev>
In-Reply-To: <399461@nixpkgs.nixlore.dev>
References: <399461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399461/commits/6b2d2f7549d315979dc07b35db3a50d81cbb6f3f
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mailhog.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/mailhog.nix b/nixos/tests/mailhog.nix
index ceab93d3b2a8..41d4a97abf3a 100644
--- a/nixos/tests/mailhog.nix
+++ b/nixos/tests/mailhog.nix
@@ -6,11 +6,9 @@
     RTUnreal
   ];
 
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.mailhog.enable = true;
-    };
+  nodes.machine = _: {
+    services.mailhog.enable = true;
+  };
 
   testScript = ''
     start_all()
@@ -19,7 +17,7 @@
     machine.wait_for_open_port(1025)
     machine.wait_for_open_port(8025)
     # Test sendmail wrapper (this uses smtp, which tests the connection)
-    machine.succeed('printf "To: root@example.com\r\n\r\nthis is the body of the email" | sendmail -f sender@example.com')
+    machine.succeed('printf "To: root@example.com\r\n\r\nthis is the body of the email" | sendmail -t -i -f sender@example.com')
     res = machine.succeed(
         "curl --fail http://localhost:8025/api/v2/messages"
     )
