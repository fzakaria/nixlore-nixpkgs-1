From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boost-build: fix overriding target when llvm
Date: Thu, 25 Jul 2024 17:56:39 +0000
Message-ID: <329961.patch.f47e3afc1e73@nixpkgs.nixlore.dev>
In-Reply-To: <329961@nixpkgs.nixlore.dev>
References: <329961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329961/commits/f47e3afc1e73dfa589bd2bc9c085b377fd304b40
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/boost-build/default.nix     |  3 ++-
 .../tools/boost-build/fix-clang-target.patch       | 14 ++++++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/boost-build/fix-clang-target.patch

diff --git a/pkgs/development/tools/boost-build/default.nix b/pkgs/development/tools/boost-build/default.nix
index a74b029d327a..fe8f1a4682fe 100644
--- a/pkgs/development/tools/boost-build/default.nix
+++ b/pkgs/development/tools/boost-build/default.nix
@@ -33,7 +33,8 @@ stdenv.mkDerivation {
     sourceRoot="$sourceRoot/tools/build"
   '';
 
-  patches = useBoost.boostBuildPatches or [];
+  patches = useBoost.boostBuildPatches or []
+    ++ lib.optional (useBoost ? version && lib.versionAtLeast useBoost.version "1.81") ./fix-clang-target.patch;
 
   # Upstream defaults to gcc on darwin, but we use clang.
   postPatch = ''
diff --git a/pkgs/development/tools/boost-build/fix-clang-target.patch b/pkgs/development/tools/boost-build/fix-clang-target.patch
new file mode 100644
index 000000000000..0e64e02e2743
--- /dev/null
+++ b/pkgs/development/tools/boost-build/fix-clang-target.patch
@@ -0,0 +1,14 @@
+--- a/src/tools/clang.jam	2024-07-25 10:38:16.278401900 -0700
++++ b/src/tools/clang.jam	2024-07-25 10:38:52.659750666 -0700
+@@ -90,11 +90,6 @@
+                 case x86-64 : arch = x86_64 ;
+                 case x86-32 : arch = i386 ;
+             }
+-
+-            toolset.flags $(toolset)
+-                OPTIONS $(condition)/<target-os>$(target-os)/<architecture>$(_architecture_)/<address-model>$(_address-model_)
+-                : "--target=$(arch)-$(vendor-sys)"
+-                : unchecked ;
+         }
+     }
+ }
