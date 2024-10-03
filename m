From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_hardened: reduce the amount of kernel packages to recurse into
Date: Thu, 03 Oct 2024 00:15:19 +0000
Message-ID: <346035.patch.2365a44e5154@nixpkgs.nixlore.dev>
In-Reply-To: <346035@nixpkgs.nixlore.dev>
References: <346035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346035/commits/2365a44e51549d40ac6ee5bd66b3fa66267a7c79
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/linux-kernels.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 3c00a5693a58..98a1b1a709d9 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -655,12 +655,15 @@ in {
     # Intentionally lacks recurseIntoAttrs, as -rc kernels will quite likely break out-of-tree modules and cause failed Hydra builds.
     linux_testing = packagesFor kernels.linux_testing;
 
+
+    # This follows linux_default
     linux_hardened = recurseIntoAttrs (packagesFor kernels.linux_hardened);
 
-    linux_5_4_hardened = recurseIntoAttrs (packagesFor kernels.linux_5_4_hardened);
-    linux_5_10_hardened = recurseIntoAttrs (packagesFor kernels.linux_5_10_hardened);
-    linux_5_15_hardened = recurseIntoAttrs (packagesFor kernels.linux_5_15_hardened);
-    linux_6_1_hardened = recurseIntoAttrs (packagesFor kernels.linux_6_1_hardened);
+    # For _hardened only recurseIntoAttrs for the latest stable, latest lts, and default versions
+    linux_5_4_hardened = packagesFor kernels.linux_5_4_hardened;
+    linux_5_10_hardened = packagesFor kernels.linux_5_10_hardened;
+    linux_5_15_hardened = packagesFor kernels.linux_5_15_hardened;
+    linux_6_1_hardened = packagesFor kernels.linux_6_1_hardened;
     linux_6_6_hardened = recurseIntoAttrs (packagesFor kernels.linux_6_6_hardened);
 
     linux_zen = recurseIntoAttrs (packagesFor kernels.linux_zen);
