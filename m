From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.nvidiaPackages.legacy_470: add patches for compatibility with kernel 6.12 or older
Date: Thu, 21 Nov 2024 16:55:33 +0000
Message-ID: <357937.patch.11b2466fcd17@nixpkgs.nixlore.dev>
In-Reply-To: <357937@nixpkgs.nixlore.dev>
References: <357937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357937/commits/11b2466fcd17d06e217937af76f3bbc3a1251424
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index df965b6175fc..319839f43df8 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -151,6 +151,11 @@ rec {
         hash = "sha256-XcPjyvKRLU5W88szWEqiWfJHFtm1IGr9jBzyt9qtdWQ=";
       };
       patchset = [
+        "0001-Fix-conftest-to-ignore-implicit-function-declaration.patch"
+        "0002-Fix-conftest-to-use-a-short-wchar_t.patch"
+        "0003-Fix-conftest-to-use-nv_drm_gem_vmap-which-has-the-se.patch"
+        "kernel-6.10.patch"
+        "kernel-6.12.patch"
       ];
     in
     generic {
@@ -160,6 +165,8 @@ rec {
       settingsSha256 = "sha256-kftQ4JB0iSlE8r/Ze/+UMnwLzn0nfQtqYXBj+t6Aguk=";
       persistencedSha256 = "sha256-iYoSib9VEdwjOPBP1+Hx5wCIMhW8q8cCHu9PULWfnyQ=";
 
+      prePatch = "pushd kernel";
+      postPatch = "popd";
       patches = (map (patch: "${aurPatches}/${patch}") patchset);
     };
 
