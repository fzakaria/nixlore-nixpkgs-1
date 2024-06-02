From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.systems.riscv-multiplatform: set linux-kernel.preferBuiltin
Date: Sun, 02 Jun 2024 19:34:54 +0000
Message-ID: <316724.patch.a9116cef2b10@nixpkgs.nixlore.dev>
In-Reply-To: <316724@nixpkgs.nixlore.dev>
References: <316724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316724/commits/a9116cef2b1027d25389951333e847ef6d842ea1
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like aarch64, riscv platforms require many drivers to be builtin to boot.
---
 lib/systems/platforms.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index d2e8f77bec03..c8951534ae90 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -535,6 +535,7 @@ rec {
       name = "riscv-multiplatform";
       target = "Image";
       autoModules = true;
+      preferBuiltin = true;
       baseConfig = "defconfig";
       DTB = true;
       extraConfig = ''
