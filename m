From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gcc: Add symlink hack for libx32
Date: Tue, 15 Apr 2025 08:40:32 +0000
Message-ID: <398802.patch.e574037908bc@nixpkgs.nixlore.dev>
In-Reply-To: <398802@nixpkgs.nixlore.dev>
References: <398802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398802/commits/e574037908bcdcb00f2d590c48da503befb7198e
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x32 library directory is libx32, add those if targeting x32
---
 pkgs/development/compilers/gcc/common/builder.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 31ee6215eb85..dd4b2b1a1732 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -259,12 +259,18 @@ originalAttrs:
           makeCompatibilitySymlink lib lib32
           makeCompatibilitySymlink lib lib64
         ''
+      + lib.optionalString stdenv.targetPlatform.isX32 ''
+        makeCompatibilitySymlink lib libx32
+      ''
       +
         # This will redirect $output/$targetConfig/lib{,32,64} to $output/$targetConfig/lib.
         lib.optionalString isCross ''
           makeCompatibilitySymlink lib $targetConfig/lib32
           makeCompatibilitySymlink lib $targetConfig/lib64
-        '';
+        ''
+      + lib.optionalString stdenv.targetPlatform.isX32 ''
+        makeCompatibilitySymlink lib $targetConfig/libx32
+      '';
 
     postInstall =
       ''
