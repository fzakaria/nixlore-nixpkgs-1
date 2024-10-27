From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test/fcitx5: add assertion message
Date: Sun, 27 Oct 2024 12:31:33 +0000
Message-ID: <351646.patch.620dccb43131@nixpkgs.nixlore.dev>
In-Reply-To: <351646@nixpkgs.nixlore.dev>
References: <351646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351646/commits/620dccb431316defe65f39a5a07da9dab2b81632
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fcitx5/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/fcitx5/default.nix b/nixos/tests/fcitx5/default.nix
index 379615bd4413..ca10590017d6 100644
--- a/nixos/tests/fcitx5/default.nix
+++ b/nixos/tests/fcitx5/default.nix
@@ -160,7 +160,7 @@ rec {
 
             ### Verify that file contents are as expected
             file_content = machine.succeed("cat ${user.home}/fcitx_test.out")
-            assert file_content == "☺一下한कか\n"
+            assert file_content == "☺一下한कか\n", f'output does not match input:\n{file_content}'
       ''
   ;
 })
