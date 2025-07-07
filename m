From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] graalvmPackages.graalvm-oracle_21: init at 21.0.6
Date: Mon, 07 Jul 2025 03:25:16 +0000
Message-ID: <423088.patch.79033f038bc5@nixpkgs.nixlore.dev>
In-Reply-To: <423088@nixpkgs.nixlore.dev>
References: <423088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423088/commits/79033f038bc5c7499c683db76514e70025146263
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/graalvm/default.nix |  1 +
 .../graalvm/graalvm-oracle/hashes.nix          | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)

diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
index 6a9b63918fc2..2deafab3e1f2 100644
--- a/pkgs/development/compilers/graalvm/default.nix
+++ b/pkgs/development/compilers/graalvm/default.nix
@@ -24,6 +24,7 @@ lib.makeScope pkgs.newScope (
     truffleruby = self.callPackage ./community-edition/truffleruby { };
 
     graalvm-oracle_24 = self.callPackage ./graalvm-oracle { version = "24"; };
+    graalvm-oracle_21 = self.callPackage ./graalvm-oracle { version = "21"; };
     graalvm-oracle = self.graalvm-oracle_24;
   }
   // lib.optionalAttrs config.allowAliases {
diff --git a/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix b/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
index 5636d6cc7fe9..984ad9114d1a 100644
--- a/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
+++ b/pkgs/development/compilers/graalvm/graalvm-oracle/hashes.nix
@@ -22,4 +22,22 @@
       url = "https://download.oracle.com/graalvm/24/archive/graalvm-jdk-24_macos-aarch64_bin.tar.gz";
     };
   };
+  "21" = {
+    "aarch64-linux" = {
+      hash = "sha256-dxswiFKFPPk/ej/EKXQd0XUCuMX6kZMN5q+N7UYeLcM=";
+      url = "https://download.oracle.com/graalvm/21/archive/graalvm-jdk-21.0.6_linux-aarch64_bin.tar.gz";
+    };
+    "x86_64-linux" = {
+      hash = "sha256-kIkiVRgyiuD2vJXKMDxE2Lncf8eo8bKd75C6sZhFCGE=";
+      url = "https://download.oracle.com/graalvm/21/archive/graalvm-jdk-21.0.6_linux-x64_bin.tar.gz";
+    };
+    "x86_64-darwin" = {
+      hash = "sha256-pOXOWaY+gyXD66LSpwkf2ZknsI4E64qQ814LNYvJ3uc=";
+      url = "https://download.oracle.com/graalvm/21/archive/graalvm-jdk-21.0.6_macos-x64_bin.tar.gz";
+    };
+    "aarch64-darwin" = {
+      hash = "sha256-PulO4nTO99D7eft5o1xLwR3whUQ0+IsYUH2nIvWWJGQ=";
+      url = "https://download.oracle.com/graalvm/21/archive/graalvm-jdk-21.0.6_macos-aarch64_bin.tar.gz";
+    };
+  };
 }
