From: "stove" <stove@rivosinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.riscv-multiplatform: set preferBuiltin = true
Date: Mon, 08 Apr 2024 21:59:27 +0000
Message-ID: <302683.patch.7960f8fe88e3@nixpkgs.nixlore.dev>
In-Reply-To: <302683@nixpkgs.nixlore.dev>
References: <302683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302683/commits/7960f8fe88e3c4cec575857f0400dca71bb9e30b
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel's riscv defconfig specifies Y for options like
PCI_HOST_GENERIC that are usually needed for boot. Setting
preferBuiltin ensures these don't end up as modules that
will likely be missing from the initrd.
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
