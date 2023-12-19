From: "Avimitin" <dev@avimit.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: add new package circt-full
Date: Tue, 19 Dec 2023 05:58:59 +0000
Message-ID: <275337.patch.19d8cbdb8268@nixpkgs.nixlore.dev>
In-Reply-To: <275337@nixpkgs.nixlore.dev>
References: <275337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275337/commits/19d8cbdb8268f4361237ef76d37e7647ce44d8c3
X-GitHub-Login: Avimitin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package contains all headers, library, and binaries combine into one derivation,
to satisfy Chisel users requirement.

Signed-off-by: Avimitin <dev@avimit.in>
---
 pkgs/development/compilers/circt/circt-full.nix | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix                 |  2 ++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/compilers/circt/circt-full.nix

diff --git a/pkgs/development/compilers/circt/circt-full.nix b/pkgs/development/compilers/circt/circt-full.nix
new file mode 100644
index 000000000000..137db8bcaa13
--- /dev/null
+++ b/pkgs/development/compilers/circt/circt-full.nix
@@ -0,0 +1,15 @@
+{ symlinkJoin, circt }:
+symlinkJoin {
+  name = "circt-full";
+  paths = [
+    circt
+    circt.lib
+    circt.dev
+
+    circt.llvm
+    circt.llvm.lib
+    circt.llvm.dev
+  ];
+
+  inherit (circt) meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 033d7685c535..3e6b446dd40d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -500,6 +500,8 @@ with pkgs;
 
   circt = callPackage ../development/compilers/circt { };
 
+  circt-full = callPackage ../development/compilers/circt/circt-full.nix { };
+
   classicube = callPackage ../games/classicube { };
 
   clj-kondo = callPackage ../development/tools/clj-kondo { };
