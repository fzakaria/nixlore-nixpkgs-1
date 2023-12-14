From: "SaltyKitkat" <56984513+SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] llvm_17: add zstd support
Date: Thu, 14 Dec 2023 07:22:32 +0000
Message-ID: <274166.patch.05d74558e81a@nixpkgs.nixlore.dev>
In-Reply-To: <274166@nixpkgs.nixlore.dev>
References: <274166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274166/commits/05d74558e81ac65df1231afa11394a84c4a82b07
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/17/llvm/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/17/llvm/default.nix b/pkgs/development/compilers/llvm/17/llvm/default.nix
index 3d05837d45da..a545f1d6b095 100644
--- a/pkgs/development/compilers/llvm/17/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/17/llvm/default.nix
@@ -17,6 +17,7 @@
 , version
 , release_version
 , zlib
+, enableZstd? true, zstd
 , which
 , sysctl
 , buildLlvmTools
@@ -95,7 +96,8 @@ in
   buildInputs = [ libxml2 libffi ]
     ++ optional enablePFM libpfm; # exegesis
 
-  propagatedBuildInputs = [ ncurses zlib ];
+  propagatedBuildInputs = [ ncurses zlib ]
+    ++ optional enableZstd zstd;
 
   nativeCheckInputs = [
     which
@@ -319,6 +321,9 @@ in
     # file and doesn't link zlib as well.
     # https://github.com/ClangBuiltLinux/tc-build/issues/150#issuecomment-845418812
     "-DLLVM_ENABLE_LIBXML2=OFF"
+  ] ++ optionals enableZstd [
+    # Since llvm 16, we can use this option to make llvm to use static version of zstd.
+    "-DLLVM_USE_STATIC_ZSTD=${toString stdenv.hostPlatform.isStatic}"
   ] ++ optionals enableManpages [
     "-DLLVM_BUILD_DOCS=ON"
     "-DLLVM_ENABLE_SPHINX=ON"
@@ -386,6 +391,8 @@ in
 
   # For the update script:
   passthru.monorepoSrc = monorepoSrc;
+  # Fir the zstd feature tests:
+  passthru.enableZstd = enableZstd;
 
   requiredSystemFeatures = [ "big-parallel" ];
   meta = llvm_meta // {
