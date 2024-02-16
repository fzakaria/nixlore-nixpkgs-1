From: "Ashley Ruglys" <ashley.ruglys@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shaderc + mcfgthreads: Get shaderc compiling with mingw
Date: Fri, 16 Feb 2024 05:19:56 +0000
Message-ID: <289217.patch.f6725ead0db0@nixpkgs.nixlore.dev>
In-Reply-To: <289217@nixpkgs.nixlore.dev>
References: <289217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289217/commits/f6725ead0db096814b6e5ee76838db9291972858
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/shaderc/default.nix   | 13 ++++++++++---
 pkgs/os-specific/windows/mcfgthreads/default.nix |  4 ++++
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/shaderc/default.nix b/pkgs/development/compilers/shaderc/default.nix
index 898238224793..35a32dc6e8bf 100644
--- a/pkgs/development/compilers/shaderc/default.nix
+++ b/pkgs/development/compilers/shaderc/default.nix
@@ -48,9 +48,16 @@ stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.isDarwin [ cctools ]
     ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [ autoSignDarwinBinariesHook ];
 
-  postInstall = ''
-    moveToOutput "lib/*.a" $static
-  '';
+  postInstall = if stdenv.targetPlatform.isWindows then
+    # There are only static libraries on windows so link the outputs
+    ''
+      ln -s $lib $static
+    ''
+  else
+    ''
+      moveToOutput "lib/*.a" $static
+    ''
+  ;
 
   cmakeFlags = [ "-DSHADERC_SKIP_TESTS=ON" ];
 
diff --git a/pkgs/os-specific/windows/mcfgthreads/default.nix b/pkgs/os-specific/windows/mcfgthreads/default.nix
index 5075107c5a3f..7ec5d4a0bbff 100644
--- a/pkgs/os-specific/windows/mcfgthreads/default.nix
+++ b/pkgs/os-specific/windows/mcfgthreads/default.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
     autoreconfHook
   ];
 
+  postInstall = ''
+    ln -s $out/lib/libmcfgthread.{dll.a,a}
+  '';
+
   meta = {
     description = "A threading support library for Windows 7 and above";
     homepage = "https://github.com/lhmouse/mcfgthread/wiki";
