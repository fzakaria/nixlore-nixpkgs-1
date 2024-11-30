From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] incus: fix container tests from image rename
Date: Sat, 30 Nov 2024 05:13:17 +0000
Message-ID: <360305.patch.c494726b98c3@nixpkgs.nixlore.dev>
In-Reply-To: <360305@nixpkgs.nixlore.dev>
References: <360305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360305/commits/c494726b98c31f34dafd0571aca743861422d391
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs          | 3 +++
 nixos/tests/incus/container.nix | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 3c29ff42fb17..c3ca7bf19112 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -212,3 +212,6 @@ ce21e97a1f20dee15da85c084f9d1148d84f853b
 
 # format files with nixfmt (#347275)
 adb9714bd909df283c66bbd641bd631ff50a4260
+
+# treewide: incus packages
+9ab59bb5fb943ad6740f64f5a79eae9642fb8211
diff --git a/nixos/tests/incus/container.nix b/nixos/tests/incus/container.nix
index ade7688b70ac..bed5b579a40c 100644
--- a/nixos/tests/incus/container.nix
+++ b/nixos/tests/incus/container.nix
@@ -20,7 +20,7 @@ import ../make-test-python.nix (
 
     container-image-metadata = "${
       releases.incusContainerMeta.${pkgs.stdenv.hostPlatform.system}
-    }/tarball/nixos-system-${pkgs.stdenv.hostPlatform.system}.tar.xz";
+    }/tarball/nixos-image-lxc-*-${pkgs.stdenv.hostPlatform.system}.tar.xz";
     container-image-rootfs = "${
       releases.incusContainerImage.${pkgs.stdenv.hostPlatform.system}
     }/nixos-lxc-image-${pkgs.stdenv.hostPlatform.system}.squashfs";
