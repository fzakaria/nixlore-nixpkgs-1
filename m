From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/boot-stage1: Adjust for new pgrep output
Date: Fri, 01 Nov 2024 02:41:17 +0000
Message-ID: <352769.patch.ec7e6bad4375@nixpkgs.nixlore.dev>
In-Reply-To: <352769@nixpkgs.nixlore.dev>
References: <352769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352769/commits/ec7e6bad43753a692539ecbe398ff484ba5ba73c
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/boot-stage1.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/boot-stage1.nix b/nixos/tests/boot-stage1.nix
index f07802b8c31e..bc6caa8ee627 100644
--- a/nixos/tests/boot-stage1.nix
+++ b/nixos/tests/boot-stage1.nix
@@ -157,7 +157,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     machine.fail("pgrep -a canary1")
     machine.fail("kill -0 $(< /run/canary2.pid)")
     machine.succeed('pgrep -a -f "^@canary3$"')
-    machine.succeed('pgrep -a -f "^kcanary$"')
+    machine.succeed('pgrep -a -f "^\\[kcanary\\]$"')
   '';
 
   meta.maintainers = with pkgs.lib.maintainers; [ aszlig ];
