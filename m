From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veracrypt: 1.26.18 -> 1.26.20, fix bug with system paths/sudo detection
Date: Sun, 09 Feb 2025 15:12:36 +0000
Message-ID: <380651.patch.16c440c04d5a@nixpkgs.nixlore.dev>
In-Reply-To: <380651@nixpkgs.nixlore.dev>
References: <380651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380651/commits/16c440c04d5a87000e749bb345d028f22ffdd7e9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f97326d605544a0ab8bb17113902c7929e3381d0)
---
 pkgs/by-name/ve/veracrypt/nix-system-paths.patch | 13 +++++++++++++
 pkgs/by-name/ve/veracrypt/package.nix            |  7 +++++--
 2 files changed, 18 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ve/veracrypt/nix-system-paths.patch

diff --git a/pkgs/by-name/ve/veracrypt/nix-system-paths.patch b/pkgs/by-name/ve/veracrypt/nix-system-paths.patch
new file mode 100644
index 000000000000..b6b86165d02a
--- /dev/null
+++ b/pkgs/by-name/ve/veracrypt/nix-system-paths.patch
@@ -0,0 +1,13 @@
+diff --git a/Platform/Unix/Process.cpp b/Platform/Unix/Process.cpp
+index 395d4bc..18601ad 100644
+--- a/Platform/Unix/Process.cpp
++++ b/Platform/Unix/Process.cpp
+@@ -52,7 +52,7 @@ namespace VeraCrypt
+ #elif TC_OPENBSD
+ 		const char* defaultDirs[] = {"/sbin", "/bin", "/usr/sbin", "/usr/bin", "/usr/X11R6/bin", "/usr/local/sbin", "/usr/local/bin"};
+ #else
+-		const char* defaultDirs[] = {"/usr/local/sbin", "/usr/local/bin", "/usr/sbin", "/usr/bin", "/sbin", "/bin"};
++		const char* defaultDirs[] = {"/run/wrappers/bin", "/run/current-system/sw/bin", "/nix/var/nix/profiles/default/bin", "/etc/profiles/per-user/$USER", "/usr/local/sbin", "/usr/local/bin", "/usr/sbin", "/usr/bin", "/sbin", "/bin"};
+ #endif
+ 		const size_t defaultDirCount = sizeof(defaultDirs) / sizeof(defaultDirs[0]);
+ 
diff --git a/pkgs/by-name/ve/veracrypt/package.nix b/pkgs/by-name/ve/veracrypt/package.nix
index 0b2ff6c4f1ea..bc5adc6aa50f 100644
--- a/pkgs/by-name/ve/veracrypt/package.nix
+++ b/pkgs/by-name/ve/veracrypt/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "veracrypt";
-  version = "1.26.18";
+  version = "1.26.20";
 
   src = fetchurl {
     url = "https://launchpad.net/veracrypt/trunk/${finalAttrs.version}/+download/VeraCrypt_${finalAttrs.version}_Source.tar.bz2";
-    hash = "sha256-fWmvHvYCgHQi50CsjMKaGHFzw4vPYZLl7GqL3tO5XBw=";
+    hash = "sha256-qhVmQPigzEPuPe3aO8g3lR3HRPLEvdhaXfZAZ4IosRY=";
   };
 
   patches = [
@@ -36,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
       ntfs = "${ntfs3g}/bin/mkfs.ntfs";
       btrfs = "${btrfs-progs}/bin/mkfs.btrfs";
     })
+
+    # https://github.com/veracrypt/VeraCrypt/commit/2cca2e1dafa405addc3af8724baf8563f352ac1c
+    ./nix-system-paths.patch
   ];
 
   sourceRoot = "src";
