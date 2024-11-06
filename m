From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.retroarch: fix test by changing expected window title
Date: Wed, 06 Nov 2024 19:12:53 +0000
Message-ID: <354067.patch.5d0cd804a5c0@nixpkgs.nixlore.dev>
In-Reply-To: <354067@nixpkgs.nixlore.dev>
References: <354067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354067/commits/5d0cd804a5c0d935c7488597cf5de66a9a88c5ff
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/retroarch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/retroarch.nix b/nixos/tests/retroarch.nix
index 330138e8b3b4..d13ed074b9c9 100644
--- a/nixos/tests/retroarch.nix
+++ b/nixos/tests/retroarch.nix
@@ -41,7 +41,7 @@ import ./make-test-python.nix (
 
         with subtest("Check RetroArch started"):
             machine.wait_until_succeeds("pgrep retroarch")
-            machine.wait_for_window("^RetroArch ")
+            machine.wait_for_window("^RetroArch")
 
         with subtest("Check configuration created"):
             machine.wait_for_file("${user.home}/.config/retroarch/retroarch.cfg")
