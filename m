From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: don't create dangling symlink
Date: Sat, 08 Feb 2025 07:18:50 +0000
Message-ID: <380287.patch.0a43448cc129@nixpkgs.nixlore.dev>
In-Reply-To: <380287@nixpkgs.nixlore.dev>
References: <380287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380287/commits/0a43448cc129536e0d32b7c8923c55bf89417abd
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes, there's just no $lib, I guess.
---
 pkgs/development/compilers/gcc/common/builder.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 1a99835aa2bd..d7b172d9d2c4 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -336,9 +336,13 @@ originalAttrs:
         done
       ''
       +
-        # Recreate the target symlink so GCC can find libgcc_s on non-split builds.
+        # Recreate the target symlink so GCC can find libgcc_s on non-split builds,
+        # but be careful to not create a dangling symlink when it doesn't exist
+        # (MinGW, maybe more?).
         lib.optionalString (with stdenv; targetPlatform.config != hostPlatform.config) ''
-          ln -s $lib/lib $lib/$targetConfig/lib
+          if [ -e $lib/lib ]; then
+            ln -s $lib/lib $lib/$targetConfig/lib
+          fi
         '';
   }
 ))
