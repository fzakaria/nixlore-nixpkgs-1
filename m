From: "Alexander Tomokhov" <alexoundos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.castopod: fix timeout
Date: Mon, 20 May 2024 21:48:06 +0000
Message-ID: <313243.patch.dddad8555c76@nixpkgs.nixlore.dev>
In-Reply-To: <313243@nixpkgs.nixlore.dev>
References: <313243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313243/commits/dddad8555c763b4a3ddfba728648a1456995b706
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Increase HTTP request timeout in selenium.
---
 nixos/tests/castopod.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/castopod.nix b/nixos/tests/castopod.nix
index 3257cd3d363c..9f167c154340 100644
--- a/nixos/tests/castopod.nix
+++ b/nixos/tests/castopod.nix
@@ -98,6 +98,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }:
             driver = Firefox(options=options, service=service)
             driver = Firefox(options=options)
             driver.implicitly_wait(30)
+            driver.set_page_load_timeout(60)
 
             # install ##########################################################
 
