From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] clang-tools: format with nixfmt (Nix RFC 166)
Date: Wed, 24 Jul 2024 17:46:49 +0000
Message-ID: <329706.patch.ffeb5e9cf294@nixpkgs.nixlore.dev>
In-Reply-To: <329706@nixpkgs.nixlore.dev>
References: <329706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329706/commits/ffeb5e9cf29466a65093916c31e08ea2f626d2c5
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Format default.nix with nixfmt in accordance with Nix RFC 166.

Manually Place the comments above the corresponding argument.

(cherry picked from commit ff60b6d3a53ce89bfb9c77fbd8ac977801f9b594)
---
 pkgs/development/tools/clang-tools/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/clang-tools/default.nix b/pkgs/development/tools/clang-tools/default.nix
index ece8f93b57a1..53147e975280 100644
--- a/pkgs/development/tools/clang-tools/default.nix
+++ b/pkgs/development/tools/clang-tools/default.nix
@@ -1,11 +1,16 @@
-{ lib, stdenv, llvmPackages, enableLibcxx ? false }:
-# enableLibcxx will use the c++ headers from clang instead of gcc.
-# This shouldn't have any effect on platforms that use clang as the default compiler already.
+{
+  lib,
+  stdenv,
+  llvmPackages,
+  # enableLibcxx will use the c++ headers from clang instead of gcc.
+  # This shouldn't have any effect on platforms that use clang as the default compiler already.
+  enableLibcxx ? false,
+}:
 
 let
   unwrapped = llvmPackages.clang-unwrapped;
-
-in stdenv.mkDerivation {
+in
+stdenv.mkDerivation {
   inherit unwrapped;
 
   pname = "clang-tools";
