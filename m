From: =?utf-8?q?Jo=C3=A3o_Nogueira?= <22820003+c4f3z1n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixosTests.nix-ld: remove redundant test with alias
Date: Wed, 16 Apr 2025 23:25:13 +0000
Message-ID: <399334.patch.bdc70ea03cd1@nixpkgs.nixlore.dev>
In-Reply-To: <399334@nixpkgs.nixlore.dev>
References: <399334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399334/commits/bdc70ea03cd10981e3cc8c47949c81d705fb90ca
X-GitHub-Login: c4f3z1n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/335290
---
 nixos/tests/nix-ld.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/nixos/tests/nix-ld.nix b/nixos/tests/nix-ld.nix
index 03f5c5e89fbf..9a1f7110eeea 100644
--- a/nixos/tests/nix-ld.nix
+++ b/nixos/tests/nix-ld.nix
@@ -26,15 +26,4 @@ in
       machine.succeed("hello")
     '';
   };
-  nix-ld-rs = makeTest {
-    name = "nix-ld-rs";
-    nodes.machine = {
-      imports = [ shared ];
-      programs.nix-ld.package = pkgs.nix-ld-rs;
-    };
-    testScript = ''
-      start_all()
-      machine.succeed("hello")
-    '';
-  };
 }
