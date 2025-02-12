From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openbsd.mount_msdos: init
Date: Wed, 12 Feb 2025 18:35:22 +0000
Message-ID: <381515.patch.3a7e3cf4a81f@nixpkgs.nixlore.dev>
In-Reply-To: <381515@nixpkgs.nixlore.dev>
References: <381515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381515/commits/3a7e3cf4a81f60bdda5ff1c3db095812b0635c56
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/openbsd/pkgs/mount_msdos/package.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/mount_msdos/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mount_msdos/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mount_msdos/package.nix
new file mode 100644
index 000000000000..d5b14a66c9a9
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mount_msdos/package.nix
@@ -0,0 +1,12 @@
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "sbin/mount_msdos";
+  extraPaths = [
+    "sbin/mount"
+  ];
+  meta.mainProgram = "mount_msdos";
+  meta.platforms = lib.platforms.openbsd;
+}
