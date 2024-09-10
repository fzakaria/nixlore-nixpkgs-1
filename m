From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: enable Rust config based on arch and kernel version
Date: Tue, 10 Sep 2024 13:46:05 +0000
Message-ID: <341017.patch.0c16cb3d4658@nixpkgs.nixlore.dev>
In-Reply-To: <341017@nixpkgs.nixlore.dev>
References: <341017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341017/commits/0c16cb3d4658b0abdc3e3572dddc2f1757b630a2
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some architectures are supported later than others, so make it evident
from the beginning if the Linux kernel can't be built with Rust on a
given target architecture with a given version of the Linux kernel.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index c0bc223b9a05..08a731b9f05e 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -490,9 +490,12 @@ let
     # of time to appear and this would hold up Linux kernel and Rust toolchain updates.
     #
     # Once Rust in the kernel has more users, we can reconsider enabling it by default.
-    rust = lib.optionalAttrs ((features.rust or false) && lib.versionAtLeast version "6.7") {
-      RUST = yes;
-      GCC_PLUGINS = no;
+    rust = lib.optionalAttrs ((features.rust or false)
+      &&  ((stdenv.isx86_64  && lib.versionAtLeast version "6.7")
+        || (stdenv.isAarch64 && lib.versionAtLeast version "6.9")
+        || (stdenv.isRiscV64 && lib.versionAtLeast version "6.10"))) {
+          RUST = yes;
+          GCC_PLUGINS = no;
     };
 
     sound = {
