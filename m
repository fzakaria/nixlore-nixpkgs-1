From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gcc: remove .la files
Date: Tue, 11 Mar 2025 15:47:30 +0000
Message-ID: <389009.patch.2b21c29f9a55@nixpkgs.nixlore.dev>
In-Reply-To: <389009@nixpkgs.nixlore.dev>
References: <389009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389009/commits/2b21c29f9a5520c5989204374c43c25be90fecc7
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/common/builder.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 47b3ed1d3adc..4900af162adf 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -278,7 +278,6 @@ originalAttrs:
       targetLibDir="''${targetConfig+$targetConfig/}lib"
 
       moveToOutput "$targetLibDir/lib*.so*" "''${!outputLib}"
-      moveToOutput "$targetLibDir/lib*.la"  "''${!outputLib}"
       moveToOutput "$targetLibDir/lib*.dylib" "''${!outputLib}"
       moveToOutput "$targetLibDir/lib*.dll.a" "''${!outputLib}"
       moveToOutput "$targetLibDir/lib*.dll" "''${!outputLib}"
@@ -288,19 +287,18 @@ originalAttrs:
           moveToOutput "$targetLibDir/lib*.a" "''${!outputLib}"
       fi
 
-      for i in "''${!outputLib}"/$targetLibDir/*.{la,py}; do
+      for i in "''${!outputLib}"/$targetLibDir/*.py; do
           substituteInPlace "$i" --replace "$out" "''${!outputLib}"
       done
 
       # Multilib and cross can't exist at the same time, so just use lib64 here
       if [ -n "$enableMultilib" ]; then
           moveToOutput "lib64/lib*.so*" "''${!outputLib}"
-          moveToOutput "lib64/lib*.la"  "''${!outputLib}"
           moveToOutput "lib64/lib*.dylib" "''${!outputLib}"
           moveToOutput "lib64/lib*.dll.a" "''${!outputLib}"
           moveToOutput "lib64/lib*.dll" "''${!outputLib}"
 
-          for i in "''${!outputLib}"/lib64/*.{la,py}; do
+          for i in "''${!outputLib}"/lib64/*.py; do
               substituteInPlace "$i" --replace "$out" "''${!outputLib}"
           done
       fi
@@ -313,6 +311,12 @@ originalAttrs:
       # More dependencies with the previous gcc or some libs (gccbug stores the build command line)
       rm -rf $out/bin/gccbug
 
+      # Remove .la files, they're not adjusted for the makeCompatibilitySymlink magic,
+      # which confuses libtool and leads to weird linking errors.
+      # Removing the files just makes libtool link .so files directly, which is usually
+      # what we want anyway.
+      find $out -name '*.la' -delete
+
       if type "install_name_tool"; then
           for i in "''${!outputLib}"/lib/*.*.dylib "''${!outputLib}"/lib/*.so.[0-9]; do
               install_name_tool -id "$i" "$i" || true
