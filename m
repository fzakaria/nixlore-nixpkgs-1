From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] openbsd.{newfs,newfs_msdos}: init
Date: Wed, 12 Feb 2025 18:35:19 +0000
Message-ID: <381515.patch.1cd6b63ee16e@nixpkgs.nixlore.dev>
In-Reply-To: <381515@nixpkgs.nixlore.dev>
References: <381515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381515/commits/1cd6b63ee16e2265597cb39079eb62ad67363f40
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/bsd/openbsd/pkgs/newfs/package.nix | 14 ++++++++++++++
 pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix  | 10 ++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/newfs/package.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/newfs/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/newfs/package.nix
new file mode 100644
index 000000000000..4aa9c128bf00
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/newfs/package.nix
@@ -0,0 +1,14 @@
+{
+  lib,
+  mkDerivation,
+}:
+
+mkDerivation {
+  path = "sbin/newfs";
+  extraPaths = [
+    "sbin/mount"
+    "sbin/disklabel"
+  ];
+  meta.mainProgram = "newfs";
+  meta.platforms = lib.platforms.openbsd;
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix b/pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix
new file mode 100644
index 000000000000..b25001111705
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/newfs_msdos.nix
@@ -0,0 +1,10 @@
+{
+  lib,
+  mkDerivation,
+}:
+
+mkDerivation {
+  path = "sbin/newfs_msdos";
+  meta.mainProgram = "newfs_msdos";
+  meta.platforms = lib.platforms.openbsd;
+}
