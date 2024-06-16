From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_6_9: add missing patch for Rust 1.78
Date: Sun, 16 Jun 2024 11:07:48 +0000
Message-ID: <320230.patch.d4ab431a2cb2@nixpkgs.nixlore.dev>
In-Reply-To: <320230@nixpkgs.nixlore.dev>
References: <320230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320230/commits/d4ab431a2cb2d93b1c27913ed23d92a358353c0b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes building the kernel with Rust enabled for x86_64.
---
 pkgs/top-level/linux-kernels.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 8f491dd848b5..cc332d6cf1d4 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -204,6 +204,7 @@ in {
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
         kernelPatches.rust_1_77-6_9
+        kernelPatches.rust_1_78
       ];
     };
 
