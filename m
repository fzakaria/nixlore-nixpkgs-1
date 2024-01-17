From: "Kou Yong Kang" <github@steve.lcou.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] antlr4.runtime.cpp: replace deprecated options for substituteInPlace
Date: Wed, 17 Jan 2024 07:26:52 +0000
Message-ID: <281477.patch.9f1dbe394bfa@nixpkgs.nixlore.dev>
In-Reply-To: <281477@nixpkgs.nixlore.dev>
References: <281477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281477/commits/9f1dbe394bfa1f0899717e8999a6c1c8b7c0f7f6
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/development/tools/parsing/antlr/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/antlr/4.nix b/pkgs/development/tools/parsing/antlr/4.nix
index 6075dd5ced66..3fb43061df3c 100644
--- a/pkgs/development/tools/parsing/antlr/4.nix
+++ b/pkgs/development/tools/parsing/antlr/4.nix
@@ -104,8 +104,8 @@ let
           ''
             subdir="antlr4${lib.optionalString (builtins.compareVersions version "4.8" != 0) "-runtime"}"
             substituteInPlace $out/lib/cmake/$subdir/antlr4-runtime-config.cmake \
-              --replace $dev/include/antlr4-runtime $\{PACKAGE_PREFIX_DIR}/include/antlr4-runtime \
-              --replace $\{PACKAGE_PREFIX_DIR}/lib $out/lib
+              --replace-fail $dev/include/antlr4-runtime $\{PACKAGE_PREFIX_DIR}/include/antlr4-runtime \
+              --replace-fail $\{PACKAGE_PREFIX_DIR}/lib $out/lib
           '';
 
         meta = with lib; {
