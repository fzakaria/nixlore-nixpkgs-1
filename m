From: "danjujan" <44864658+danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.nvidiaPackages.legacy_470: fix compiling on kernel > 6.6
Date: Sat, 30 Nov 2024 10:39:29 +0000
Message-ID: <360367.patch.3b73342d8c33@nixpkgs.nixlore.dev>
In-Reply-To: <360367@nixpkgs.nixlore.dev>
References: <360367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360367/commits/3b73342d8c335df66b29a6a28f0b236bcc39092b
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index dec82cb65dfa..f42b9c832636 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -136,12 +136,30 @@ rec {
   };
 
   # Last one supporting Kepler architecture
-  legacy_470 = generic {
+  legacy_470 = let
+    # Source corresponding to https://aur.archlinux.org/packages/nvidia-470xx-dkms
+    aurPatches = fetchgit {
+      url = "https://aur.archlinux.org/nvidia-470xx-utils.git";
+      rev = "3ead0736b24d809c6b4390748feb11f1c3c1f342";
+      hash = "sha256-XcPjyvKRLU5W88szWEqiWfJHFtm1IGr9jBzyt9qtdWQ=";
+    };
+    patchset = [
+      "0001-Fix-conftest-to-ignore-implicit-function-declaration.patch"
+      "0002-Fix-conftest-to-use-a-short-wchar_t.patch"
+      "0003-Fix-conftest-to-use-nv_drm_gem_vmap-which-has-the-se.patch"
+      "kernel-6.10.patch"
+      "kernel-6.12.patch"
+    ];
+  in generic {
     version = "470.256.02";
     sha256_64bit = "sha256-1kUYYt62lbsER/O3zWJo9z6BFowQ4sEFl/8/oBNJsd4=";
     sha256_aarch64 = "sha256-e+QvE+S3Fv3JRqC9ZyxTSiCu8gJdZXSz10gF/EN6DY0=";
     settingsSha256 = "sha256-kftQ4JB0iSlE8r/Ze/+UMnwLzn0nfQtqYXBj+t6Aguk=";
     persistencedSha256 = "sha256-iYoSib9VEdwjOPBP1+Hx5wCIMhW8q8cCHu9PULWfnyQ=";
+
+    prePatch = "pushd kernel";
+    postPatch = "popd";
+    patches = (map (patch: "${aurPatches}/${patch}") patchset);
   };
 
   # Last one supporting x86
