From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kernel/common-config: add MEM_ALLOC_PROFILING by default
Date: Mon, 27 May 2024 14:29:31 +0000
Message-ID: <315100.patch.da7e3b7ccffc@nixpkgs.nixlore.dev>
In-Reply-To: <315100@nixpkgs.nixlore.dev>
References: <315100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315100/commits/da7e3b7ccffc9d94a3963baba55db8f15ba05200
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in 22d407b164ff79de42d21f37d99f9ee7abdd51c8 ("lib: add allocation tagging support for memory allocation profiling")
part of 6.10-rc1.

This is a low performance impact feature to track memory leaks and other
allocation-related issues in the kernel.

See:

[1]: https://lwn.net/Articles/974380/
[2]: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=ebdf9ad4ca98

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 84090cba867e..c53cb8211a58 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -78,6 +78,10 @@ let
 
       # Export known printks in debugfs
       PRINTK_INDEX              = whenAtLeast "5.15" yes;
+      # According to Kconfig, this has low performance and memory impact.
+      # Track memory leaks and performance issues related to allocations.
+      MEM_ALLOC_PROFILING                                                = whenAtLeast "6.10" yes;
+      MEM_ALLOC_PROFILING_ENABLED_BY_DEFAULT                             = whenAtLeast "6.10" yes;
     };
 
     power-management = {
