From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shufflecake: 0.4.4 -> 0.5.1
Date: Mon, 06 Jan 2025 20:20:40 +0000
Message-ID: <371543.patch.619747c9b701@nixpkgs.nixlore.dev>
In-Reply-To: <371543@nixpkgs.nixlore.dev>
References: <371543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371543/commits/619747c9b70176baf788ec33808784363a6db89b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf94a919945f0ecb489135ca47a7203416cbfb0a)
---
 pkgs/os-specific/linux/shufflecake/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/shufflecake/default.nix b/pkgs/os-specific/linux/shufflecake/default.nix
index 2cce9f4fee18..372c237e651b 100644
--- a/pkgs/os-specific/linux/shufflecake/default.nix
+++ b/pkgs/os-specific/linux/shufflecake/default.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   name = "shufflecake";
-  version = "0.4.4";
+  version = "0.5.1";
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "shufflecake";
     repo = "shufflecake-c";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zvGHM5kajJlROI8vg1yZQ5NvJvuGLV2iKvumdW8aglA=";
+    hash = "sha256-ULRx+WEz7uQ1C0JDaXORo6lmiwBAwD20j/XP92YE/K0=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [ oluceps ];
     outputsToInstall = [ "bin" ];
     platforms = platforms.linux;
-    broken = kernel.kernelOlder "6.1";
+    broken = kernel.kernelOlder "6.1" || kernel.meta.name == "linux-lqx-6.12.1";
   };
 })
