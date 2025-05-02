From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] linuxManualConfig: keep *.dtsi in dev output
Date: Fri, 02 May 2025 21:23:20 +0000
Message-ID: <403746.patch.a41fb8107ede@nixpkgs.nixlore.dev>
In-Reply-To: <403746@nixpkgs.nixlore.dev>
References: <403746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403746/commits/a41fb8107ede7e0059059659a09816d668e50056
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/manual-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index c0c6713fc346..e4b1124c4772 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -488,6 +488,9 @@ lib.makeOverridable (
           # Keep linker scripts (they are required for out-of-tree modules on aarch64)
           find .  -type f -name '*.lds' -print0 | xargs -0 -r chmod u-w
 
+          # Keep devicetree related files (they are required for out-of-tree dts compile)
+          find -L scripts/dtc/include-prefixes -type f -name '*.dtsi' -print0 | xargs -0 -r chmod u-w
+
           # Keep root and arch-specific Makefiles
           chmod u-w Makefile arch/"$arch"/Makefile*
 
