From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clazy: fix darwin builds
Date: Thu, 19 Dec 2024 10:04:09 +0000
Message-ID: <366479.patch.62492d508971@nixpkgs.nixlore.dev>
In-Reply-To: <366479@nixpkgs.nixlore.dev>
References: <366479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366479/commits/62492d5089710443c15022c77d6a9e6579df59f1
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/clazy/default.nix          | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/analysis/clazy/default.nix b/pkgs/development/tools/analysis/clazy/default.nix
index ceaa4a8ea65a..1952ac00146c 100644
--- a/pkgs/development/tools/analysis/clazy/default.nix
+++ b/pkgs/development/tools/analysis/clazy/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   llvmPackages,
   cmake,
+  coreutils,
+  gawk,
   makeWrapper,
   versionCheckHook,
   gitUpdater,
@@ -30,13 +32,18 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
+  postPatch = ''
+    # clazy expects brew readlink on macOS, but we have the GNU version
+    substituteInPlace CMakeLists.txt --replace-fail greadlink ${coreutils}/bin/readlink
+  '';
+
   postInstall = ''
     wrapProgram $out/bin/clazy \
-      --suffix PATH               : "${llvmPackages.clang}/bin/"                            \
-      --suffix CPATH              : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"     \
-      --suffix CPATH              : "${llvmPackages.clang}/resource-root/include"           \
-      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libcxx-cxxflags)" \
-      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"     \
+      --suffix PATH               : "${llvmPackages.clang}/bin/:${coreutils}/bin/:${gawk}/bin/" \
+      --suffix CPATH              : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"      \
+      --suffix CPATH              : "${llvmPackages.clang}/resource-root/include"            \
+      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libcxx-cxxflags)"  \
+      --suffix CPLUS_INCLUDE_PATH : "$(<${llvmPackages.clang}/nix-support/libc-cflags)"      \
       --suffix CPLUS_INCLUDE_PATH : "${llvmPackages.clang}/resource-root/include"
 
     wrapProgram $out/bin/clazy-standalone \
@@ -63,6 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/KDE/clazy/blob/${finalAttrs.version}/Changelog";
     license = lib.licenses.lgpl2Plus;
     maintainers = [ lib.maintainers.cadkin ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
