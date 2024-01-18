From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.systems.examples: add alpha-unknown-linux-gnu
Date: Thu, 18 Jan 2024 08:32:15 +0000
Message-ID: <281726.patch.b1671b2ef365@nixpkgs.nixlore.dev>
In-Reply-To: <281726@nixpkgs.nixlore.dev>
References: <281726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281726/commits/b1671b2ef36550c2990f41ff9c8078c459c8468f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix  | 2 +-
 lib/systems/examples.nix | 4 ++++
 lib/tests/systems.nix    | 2 +-
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 13f029ee1f40..84f610251598 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -25,7 +25,7 @@ let
     "javascript-ghcjs"
 
     # Linux
-    "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux"
+    "alpha-linux" "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux"
     "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux" "microblaze-linux"
     "microblazeel-linux" "mips-linux" "mips64-linux" "mips64el-linux"
     "mipsel-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux"
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 75578b974945..d6d777732b02 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -235,6 +235,10 @@ rec {
     libc = "newlib";
   };
 
+  alpha-unknown-linux-gnu = {
+    config = "alpha-unknown-linux-gnu";
+  };
+
   #
   # Redox
   #
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index e142ff307fbd..110f0c59199e 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -57,7 +57,7 @@ lib.runTests (
   testredox = mseteq redox [ "x86_64-redox" ];
   testgnu = mseteq gnu (linux /* ++ kfreebsd ++ ... */);
   testillumos = mseteq illumos [ "x86_64-solaris" ];
-  testlinux = mseteq linux [ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mips-linux" "mips64-linux" "mips64el-linux" "mipsel-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" ];
+  testlinux = mseteq linux [ "aarch64-linux" "alpha-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mips-linux" "mips64-linux" "mips64el-linux" "mipsel-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" ];
   testnetbsd = mseteq netbsd [ "aarch64-netbsd" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "i686-netbsd" "m68k-netbsd" "mipsel-netbsd" "powerpc-netbsd" "riscv32-netbsd" "riscv64-netbsd" "x86_64-netbsd" ];
   testopenbsd = mseteq openbsd [ "i686-openbsd" "x86_64-openbsd" ];
   testwindows = mseteq windows [ "i686-cygwin" "x86_64-cygwin" "i686-windows" "x86_64-windows" ];
