From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.mount_nullfs: init
Date: Tue, 11 Feb 2025 19:14:06 +0000
Message-ID: <381258.patch.6fd9de8bb1f0@nixpkgs.nixlore.dev>
In-Reply-To: <381258@nixpkgs.nixlore.dev>
References: <381258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381258/commits/6fd9de8bb1f0cead4ae279a5452cafb1f51e173a
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/mount_nullfs.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/mount_nullfs.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mount_nullfs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mount_nullfs.nix
new file mode 100644
index 000000000000..32717aa22dd7
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/mount_nullfs.nix
@@ -0,0 +1,10 @@
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "sbin/mount_nullfs";
+  extraPaths = [ "sbin/mount" ];
+
+  meta.platforms = lib.platforms.freebsd;
+}
