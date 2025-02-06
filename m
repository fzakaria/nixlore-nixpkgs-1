From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxManualConfig: keep *.dtsi in dev output
Date: Thu, 06 Feb 2025 09:22:15 +0000
Message-ID: <379794.patch.1b8b85c05eec@nixpkgs.nixlore.dev>
In-Reply-To: <379794@nixpkgs.nixlore.dev>
References: <379794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379794/commits/1b8b85c05eecfbb1596f6368593cf223c193aa8f
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/manual-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index e7f9f38537b2..925541b6a2db 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -388,6 +388,9 @@ let
         # Keep linker scripts (they are required for out-of-tree modules on aarch64)
         find .  -type f -name '*.lds' -print0 | xargs -0 -r chmod u-w
 
+        # Keep devicetree source include files (they are required for out-of-tree dts compile)
+        find arch/"$arch" -type f -name '*.dtsi' -print0 | xargs -0 -r chmod u-w
+
         # Keep root and arch-specific Makefiles
         chmod u-w Makefile arch/"$arch"/Makefile*
 
