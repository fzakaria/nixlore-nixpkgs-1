From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_{18,git}.libcxx: enable modules
Date: Sun, 14 Apr 2024 02:47:02 +0000
Message-ID: <303956.patch.c946859f5ea0@nixpkgs.nixlore.dev>
In-Reply-To: <303956@nixpkgs.nixlore.dev>
References: <303956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303956/commits/c946859f5ea0b4606e4e949280cbeaedf76e1a76
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/libcxx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
index 0e91f50551c5..eaa4ab0d6430 100644
--- a/pkgs/development/compilers/llvm/common/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/common/libcxx/default.nix
@@ -83,6 +83,8 @@ let
     "-DLIBCXX_ENABLE_EXCEPTIONS=OFF"
   ] ++ lib.optionals (!enableShared) [
     "-DLIBCXX_ENABLE_SHARED=OFF"
+  ] ++ lib.optionals (lib.versionAtLeast release_version "18") [
+    "-DLIBCXX_INSTALL_MODULES=ON"
   ];
 
   cmakeFlags = [
