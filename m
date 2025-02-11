From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.umount: init
Date: Tue, 11 Feb 2025 23:26:00 +0000
Message-ID: <381306.patch.79355d4bc5b1@nixpkgs.nixlore.dev>
In-Reply-To: <381306@nixpkgs.nixlore.dev>
References: <381306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381306/commits/79355d4bc5b1fce8318be3dfac9b0bd89cccf47e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/umount.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/umount.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/umount.nix b/pkgs/os-specific/bsd/freebsd/pkgs/umount.nix
new file mode 100644
index 000000000000..07befa596e24
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/umount.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "sbin/umount";
+  extraPaths = [
+    "sbin/mount"
+    "usr.sbin/rpc.umntall"
+  ];
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  meta.platforms = lib.platforms.freebsd;
+}
