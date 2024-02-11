From: "Kazutoshi Noguchi" <noguchi.kazutosi+Az0Gjft4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: set ARCH_MMAP_RND_BITS to the maximum
Date: Sun, 11 Feb 2024 16:30:08 +0000
Message-ID: <288073.patch.7f227add87e6@nixpkgs.nixlore.dev>
In-Reply-To: <288073@nixpkgs.nixlore.dev>
References: <288073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288073/commits/7f227add87e659e38c1f63771e39640b4e6b14ee
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mitigates broken ASLR on >=2MB libraries.

https://zolutal.github.io/aslrnt/
---
 nixos/doc/manual/release-notes/rl-2405.section.md | 2 ++
 pkgs/os-specific/linux/kernel/common-config.nix   | 9 +++++++++
 2 files changed, 11 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index e11524f0de8a..a86e2bf3e346 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -239,6 +239,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
   - The `erlang_node_short_name`, `erlang_node_name`, `port` and `options` configuration parameters are gone, and have been replaced with an `environment` parameter.
     Use the appropriate [environment variables](https://hexdocs.pm/livebook/readme.html#environment-variables) inside `environment` to configure the service instead.
 
+- Default `CONFIG_ARCH_MMAP_RND_BITS` are set to the maximum to mitigate [kernel >=5.18 ASLR regression](https://zolutal.github.io/aslrnt/).  This may lead to programs breaking, specially the ones running on limited virtual address space. To get the previous behavior, check the minimum value with `zcat /proc/config.gz | grep "ARCH_MMAP_RND_BITS_MIN"` and set `boot.kernel.sysctl."vm.mmap_rnd_bits"` to the minimum.
+
 ## Other Notable Changes {#sec-release-24.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 69f16fd79cf6..f8b9697c9fb7 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -590,6 +590,15 @@ let
       CRYPTO_DRBG_HASH                 = yes;
       CRYPTO_DRBG_CTR                  = yes;
 
+      # Set ARCH_MMAP_RND_{COMPAT_,}BITS to the maximum to regain ASLR entropy
+      # https://zolutal.github.io/aslrnt/
+      # https://git.launchpad.net/~ubuntu-kernel/ubuntu/+source/linux/+git/noble/commit/?h=master-next&id=760c2b1fa1f5e95be1117bc7b80afb8441d4b002
+      ARCH_MMAP_RND_BITS = whenAtLeast "5.18" (mkMerge (with stdenv.hostPlatform; [
+        (mkIf isAarch64 (freeform "33"))
+        (mkIf isPower64 (freeform "32"))
+        (mkIf isRiscV64 (freeform "24"))
+        (mkIf isx86_64 (freeform "32"))
+      ]));
     } // optionalAttrs stdenv.hostPlatform.isx86_64 {
       # Enable Intel SGX
       X86_SGX     = whenAtLeast "5.11" yes;
