From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/systemd-boot: fix option bootCounting test evaluation
Date: Wed, 31 Jul 2024 15:13:57 +0000
Message-ID: <331321.patch.f240543c7f65@nixpkgs.nixlore.dev>
In-Reply-To: <331321@nixpkgs.nixlore.dev>
References: <331321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331321/commits/f240543c7f656afdc0b847be526d117ff60b3977
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-boot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 93efd128bfcb..ca6464614d4d 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -506,7 +506,7 @@ rec {
       baseConfig = { pkgs, lib, ... }: {
         imports = [ common ];
         boot.loader.systemd-boot.bootCounting.enable = true;
-        boot.loader.systemd-boot.bootCounting.trials = 2;
+        boot.loader.systemd-boot.bootCounting.tries = 2;
       };
     in
     makeTest {
