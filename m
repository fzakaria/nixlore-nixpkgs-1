From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] doc: section Linux Kernel: Use runPhase to run a phase
Date: Mon, 25 Mar 2024 23:26:26 +0000
Message-ID: <299045.patch.aba96cf35a11@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/aba96cf35a112fe215c00971bfb4c2090003a926
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't assume unpackPhase is a Bash function.
---
 doc/packages/linux.section.md | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index 4c3b2a3b132a..494ce68936e5 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -87,8 +87,7 @@ To edit the `.config` file for Linux X.Y from within Nix, proceed as follows:
 
 ```ShellSession
 $ nix-shell '<nixpkgs>' -A linuxKernel.kernels.linux_X_Y.configEnv
-$ unpackPhase
-$ cd linux-*
+$ runPhase unpackPhase # Unpack and cd $sourceRoot
 $ make nconfig
 ```
 
@@ -104,8 +103,7 @@ See the snippet below as an example.
 ```ShellSession
 $ nix-build '<nixpkgs>' -A linuxPackages.kernel.dev
 $ nix-shell '<nixpkgs>' -A linuxPackages.kernel
-$ unpackPhase
-$ cd linux-*
+$ runPhase unpackPhase
 $ make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox modules
 # insmod ./drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.ko
 ```
