From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] luaformatter: fix substituteAll usage
Date: Sun, 20 Oct 2024 15:33:58 +0000
Message-ID: <350039.patch.359cf4b159be@nixpkgs.nixlore.dev>
In-Reply-To: <350039@nixpkgs.nixlore.dev>
References: <350039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350039/commits/359cf4b159beb299ad6663bd1c44a3e866e9713d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luaformatter/fix-lib-paths.patch | 2 +-
 pkgs/by-name/lu/luaformatter/package.nix         | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luaformatter/fix-lib-paths.patch b/pkgs/by-name/lu/luaformatter/fix-lib-paths.patch
index 610a313ca27c..c2931c17628c 100644
--- a/pkgs/by-name/lu/luaformatter/fix-lib-paths.patch
+++ b/pkgs/by-name/lu/luaformatter/fix-lib-paths.patch
@@ -12,7 +12,7 @@ index 4a21b94..0ac7911 100644
 -  ${PROJECT_SOURCE_DIR}/third_party/antlr4/runtime/Cpp/runtime/src
 +  @libargs@/include
 +  @catch2@/include
-+  @yaml-cpp@/include
++  @yamlCpp@/include
 +  @antlr4RuntimeCpp@/include/antlr4-runtime
    ${PROJECT_SOURCE_DIR}/src/
    )
diff --git a/pkgs/by-name/lu/luaformatter/package.nix b/pkgs/by-name/lu/luaformatter/package.nix
index 963d00991bc5..06bb68264588 100644
--- a/pkgs/by-name/lu/luaformatter/package.nix
+++ b/pkgs/by-name/lu/luaformatter/package.nix
@@ -27,7 +27,8 @@ stdenv.mkDerivation rec {
     (substituteAll {
       src = ./fix-lib-paths.patch;
       antlr4RuntimeCpp = antlr4.runtime.cpp.dev;
-      inherit libargs catch2 yaml-cpp;
+      yamlCpp = yaml-cpp;
+      inherit libargs catch2;
     })
   ];
 
