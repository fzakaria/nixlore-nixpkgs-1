From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] Revert "gcc: use stdenv.cc.bintools instead of targetPackages_bintools in buildInputs"
Date: Tue, 23 Jan 2024 19:49:01 +0000
Message-ID: <283295.patch.f3b4dee845cc@nixpkgs.nixlore.dev>
In-Reply-To: <283295@nixpkgs.nixlore.dev>
References: <283295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283295/commits/f3b4dee845cc4d2b131c3b21eba0b0d68b2698e6
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0899b6b8746790eec9dc49ea4f4a6c3def072e3b.
---
 pkgs/development/compilers/gcc/common/dependencies.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/dependencies.nix b/pkgs/development/compilers/gcc/common/dependencies.nix
index 6d46ef9fcba7..99a50305fe4a 100644
--- a/pkgs/development/compilers/gcc/common/dependencies.nix
+++ b/pkgs/development/compilers/gcc/common/dependencies.nix
@@ -77,7 +77,7 @@ in
   ]
   ++ optionals (lib.versionAtLeast version "10") [ libxcrypt ]
   ++ [
-    stdenv.cc.bintools # For linking code at run-time
+    targetPackages_bintools # For linking code at run-time
   ]
   ++ optionals (lib.versionOlder version "5" && cloog != null) [ cloog ]
   ++ optionals (isl != null) [ isl ]
