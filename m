From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openbsd.{fsck,fsck_ffs,fsck_msdos}: init
Date: Tue, 07 Jan 2025 07:11:10 +0000
Message-ID: <371707.patch.fb6a7bfe74eb@nixpkgs.nixlore.dev>
In-Reply-To: <371707@nixpkgs.nixlore.dev>
References: <371707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371707/commits/fb6a7bfe74ebeca9a86a96ece73242a11d34352c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/fsck.nix       | 4 ++++
 pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix   | 8 ++++++++
 pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix | 5 +++++
 3 files changed, 17 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/fsck.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fsck.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fsck.nix
new file mode 100644
index 000000000000..c1afc90746ae
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fsck.nix
@@ -0,0 +1,4 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "sbin/fsck";
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix
new file mode 100644
index 000000000000..85ff031ad488
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fsck_ffs.nix
@@ -0,0 +1,8 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "sbin/fsck_ffs";
+  extraPaths = [
+    "sbin/fsck"
+    "sys/ufs/ffs"
+  ];
+}
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix
new file mode 100644
index 000000000000..103728248610
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fsck_msdos.nix
@@ -0,0 +1,5 @@
+{ mkDerivation }:
+mkDerivation {
+  path = "sbin/fsck_msdos";
+  extraPaths = [ "sbin/fsck" ];
+}
