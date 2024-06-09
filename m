From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.ladybird: use programs.ladybird option
Date: Sun, 09 Jun 2024 08:19:01 +0000
Message-ID: <318476.patch.159b71167b9c@nixpkgs.nixlore.dev>
In-Reply-To: <318476@nixpkgs.nixlore.dev>
References: <318476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318476/commits/159b71167b9c509f260d116cbd9111fcb9333a4f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21aa5ae374d8d8ae581ef6d9cb3b11a01708c6a6)
---
 nixos/tests/ladybird.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/ladybird.nix b/nixos/tests/ladybird.nix
index 8ed0f47887c7..85c23353a668 100644
--- a/nixos/tests/ladybird.nix
+++ b/nixos/tests/ladybird.nix
@@ -10,9 +10,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     ];
 
     services.xserver.enable = true;
-    environment.systemPackages = [
-      pkgs.ladybird
-    ];
+    programs.ladybird.enable = true;
   };
 
   enableOCR = true;
