From: "Quantenzitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added linux_{default,latest} to linuxKernel.kernels
Date: Wed, 05 Jun 2024 16:31:14 +0000
Message-ID: <317498.patch.a7e4ae9c8c48@nixpkgs.nixlore.dev>
In-Reply-To: <317498@nixpkgs.nixlore.dev>
References: <317498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317498/commits/a7e4ae9c8c483e57c87d99efb526ecd5f6cf2826
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this improves discoverability, as many users (including me) have been confused why only custom kernels are available

fixes #260636
---
 pkgs/top-level/linux-kernels.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 24eadff372f1..ea747650f21d 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -221,6 +221,10 @@ in {
        then latest
        else testing;
 
+    linux_default = packageAliases.linux_default.kernel;
+
+    linux_latest = packageAliases.linux_latest.kernel;
+
     # Using zenKernels like this due lqx&zen came from one source, but may have different base kernel version
     # https://github.com/NixOS/nixpkgs/pull/161773#discussion_r820134708
     zenKernels = callPackage ../os-specific/linux/kernel/zen-kernels.nix;
