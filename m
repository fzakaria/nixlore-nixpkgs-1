From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kernel: Expose the unpatched kernel
Date: Thu, 28 Mar 2024 11:25:04 +0000
Message-ID: <299736.patch.f938cea1a388@nixpkgs.nixlore.dev>
In-Reply-To: <299736@nixpkgs.nixlore.dev>
References: <299736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299736/commits/f938cea1a388a7c784785841455f4018700bc0d7
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment in the code explains my motives :)
---
 nixos/modules/system/boot/kernel.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 950cff386d02..34fec1a80eb8 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -46,6 +46,9 @@ in
           kernelPatches = (originalArgs.kernelPatches or []) ++ kernelPatches;
           features = lib.recursiveUpdate super.kernel.features features;
         });
+        # Allows kernel patches to refer to the kernel version without introducing
+        # an infinite recursion.
+        kernelVersion = super.kernel.version;
       });
       # We don't want to evaluate all of linuxPackages for the manual
       # - some of it might not even evaluate correctly.
