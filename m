From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen, linux_lqx: add missing top-level attributes.
Date: Fri, 12 Jan 2024 15:42:08 +0000
Message-ID: <280527.patch.e826a8b867ea@nixpkgs.nixlore.dev>
In-Reply-To: <280527@nixpkgs.nixlore.dev>
References: <280527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280527/commits/e826a8b867ea1316b8922733468cd433ef3912cc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other kernels have their kernel at top level, but zen's are missing.

(cherry picked from commit 07f2cd9ac2e5a5596c6ada00b9eabcc915f414bb)
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67c9e9c70905..0ce4f8e3e486 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28227,7 +28227,9 @@ with pkgs;
 
   # zen-kernel
   linuxPackages_zen = linuxKernel.packages.linux_zen;
+  linux_zen = linuxPackages_zen.kernel;
   linuxPackages_lqx = linuxKernel.packages.linux_lqx;
+  linux_lqx = linuxPackages_lqx.kernel;
 
   # XanMod kernel
   linuxPackages_xanmod = linuxKernel.packages.linux_xanmod;
