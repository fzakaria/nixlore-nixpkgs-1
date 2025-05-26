From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mealie: fix test
Date: Mon, 26 May 2025 11:16:57 +0000
Message-ID: <411087.patch.f782cd6e3bf3@nixpkgs.nixlore.dev>
In-Reply-To: <411087@nixpkgs.nixlore.dev>
References: <411087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411087/commits/f782cd6e3bf32dc9b0ff9c980a09308b2968ee0e
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`simple` was never defined, I assume that this was supposed to be
`sqlite`.
---
 nixos/tests/mealie.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/mealie.nix b/nixos/tests/mealie.nix
index 21e96dea4114..e296d5180ecd 100644
--- a/nixos/tests/mealie.nix
+++ b/nixos/tests/mealie.nix
@@ -36,8 +36,8 @@ import ./make-test-python.nix (
         node.succeed("curl --fail http://localhost:9001")
 
       test_mealie(sqlite)
-      simple.send_monitor_command("quit")
-      simple.wait_for_shutdown()
+      sqlite.send_monitor_command("quit")
+      sqlite.wait_for_shutdown()
       test_mealie(postgres)
     '';
   }
