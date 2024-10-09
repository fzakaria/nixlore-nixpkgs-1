From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] overrideLibcxx: limit symbols in the override to the original version
Date: Wed, 09 Oct 2024 02:15:19 +0000
Message-ID: <347388.patch.a9f4b60eaba5@nixpkgs.nixlore.dev>
In-Reply-To: <347388@nixpkgs.nixlore.dev>
References: <347388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347388/commits/a9f4b60eaba5730e446ffd546893983398ea583f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin’s linkers support text-based stubs, which allows the override to
use the “system” libc++ while limiting the symbols to those in the
original version.
---
 pkgs/stdenv/adapters.nix | 43 ++++++++++++++++++++++++++++++++++------
 1 file changed, 37 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 864056bc5171..029f08d8cf57 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -68,12 +68,43 @@ rec {
       libcxx = pkgs.runCommand "${stdenvLibcxx.name}-${llvmLibcxxVersion}" {
         outputs = [ "out" "dev" ];
         isLLVM = true;
-      } ''
-        mkdir -p "$dev/nix-support"
-        ln -s '${stdenvLibcxx}' "$out"
-        echo '${stdenvLibcxx}' > "$dev/nix-support/propagated-build-inputs"
-        ln -s '${lib.getDev llvmLibcxx}/include' "$dev/include"
-      '';
+      } (
+        ''
+          mkdir -p "$dev/nix-support"
+          ln -s '${lib.getDev llvmLibcxx}/include' "$dev/include"
+        ''
+        + (
+          # Use `tapi` on Darwin to generate stubs with only the symbols from the older libc++ version
+          # while still linking to the newer one.
+          if stdenv.hostPlatform.isDarwin then
+            ''
+              mkdir -p "$out/lib"
+              for stdenvFile in '${stdenvLibcxx}'"/lib/"*; do
+                filename=$(basename "$stdenvFile")
+                llvmFile='${llvmLibcxx}'"/lib/$filename"
+                if isMachO "$stdenvFile"; then
+                  tbdFile=$out/lib/''${filename%.*}.tbd
+                  # Don’t run `tapi` on symlinks. Create updated symlinks pointing to the tbd instead.
+                  if [ -L "$stdenvFile" ]; then
+                    srcName=$(readlink "$stdenvFile")
+                    ln -s "''${srcName%.*}.tbd" "$tbdFile"
+                  else
+                    ${lib.getExe pkgs.pkgsBuildHost.libtapi} stubify "$llvmFile" --filetype=tbd-v4 -o "$tbdFile"
+                    substituteInPlace "$tbdFile" --replace-fail "$llvmFile" "$stdenvFile"
+                  fi
+                else
+                  ln -s "$file" "$out/lib/$filename"
+                fi
+              done
+              echo "$out" > "$dev/nix-support/propagated-build-inputs"
+            ''
+          else
+            ''
+              ln -s '${stdenvLibcxx}' "$out"
+              echo '${stdenvLibcxx}' > "$dev/nix-support/propagated-build-inputs"
+            ''
+        )
+      );
     in
     # Return the stdenv libc++ in case it’s the same version as the LLVM version. This can happen on Darwin
     # when `overrideLibcxx` is used with an LLVM stdenv version that matches the default LLVM version.
