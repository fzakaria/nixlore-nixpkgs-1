From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] or-tools: unpin protobuf and abseil
Date: Wed, 09 Apr 2025 15:57:38 +0000
Message-ID: <397405.patch.05304f5bbb9d@nixpkgs.nixlore.dev>
In-Reply-To: <397405@nixpkgs.nixlore.dev>
References: <397405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397405/commits/05304f5bbb9d629836d284e22ff386438a86970f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/or-tools/package.nix | 2 +-
 pkgs/top-level/all-packages.nix      | 7 -------
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index 2443016c304c..7e01246887bd 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     abseil-cpp
     highs
     protobuf
-    (python3.pkgs.protobuf.override { protobuf = protobuf; })
+    python3.pkgs.protobuf
     python3.pkgs.immutabledict
     python3.pkgs.numpy
     python3.pkgs.pandas
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 600fb95c219e..92a60a68aa97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18155,13 +18155,6 @@ with pkgs;
     nodejs = nodejs_20;
   };
 
-  or-tools = callPackage ../by-name/or/or-tools/package.nix {
-    protobuf = protobuf_29.override {
-      abseil-cpp = abseil-cpp_202407;
-    };
-    abseil-cpp = abseil-cpp_202407;
-  };
-
   p4est-sc = callPackage ../development/libraries/science/math/p4est-sc {
     p4est-sc-debugEnable = false;
   };
