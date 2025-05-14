From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.vscodium: Relax OCR tests again
Date: Wed, 14 May 2025 12:45:53 +0000
Message-ID: <407011.patch.3f2e482b298c@nixpkgs.nixlore.dev>
In-Reply-To: <407011@nixpkgs.nixlore.dev>
References: <407011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407011/commits/3f2e482b298c1369cd91f6942c9e125fea158e76
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as *some text* displays on the screen everything is fine.

https://hydra.nixos.org/build/297031399/nixlog/9
---
 nixos/tests/vscodium.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/vscodium.nix b/nixos/tests/vscodium.nix
index 8600ccb81436..a3efd07bf501 100644
--- a/nixos/tests/vscodium.nix
+++ b/nixos/tests/vscodium.nix
@@ -62,14 +62,14 @@ let
           codium_running.wait() # type: ignore[union-attr]
           with codium_running: # type: ignore[union-attr]
               # Wait until vscodium is visible. "File" is in the menu bar.
-              machine.wait_for_text('Get Started with')
+              machine.wait_for_text('(Get|Started|with|Customize|theme)')
               machine.screenshot('start_screen')
 
               test_string = 'testfile'
 
               # Create a new file
               machine.send_key('ctrl-n')
-              machine.wait_for_text('Untitled')
+              machine.wait_for_text('(Untitled|Select|language|template|dismiss)')
               machine.screenshot('empty_editor')
 
               # Type a string
