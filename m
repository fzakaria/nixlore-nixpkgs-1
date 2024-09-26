From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] light: nixfmt
Date: Thu, 26 Sep 2024 03:51:19 +0000
Message-ID: <344563.patch.d371bd12884e@nixpkgs.nixlore.dev>
In-Reply-To: <344563@nixpkgs.nixlore.dev>
References: <344563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344563/commits/d371bd12884e3945732cf178198f94f1c98f3ae4
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/light/default.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/light/default.nix b/pkgs/os-specific/linux/light/default.nix
index 5a5064719fef..41442b372576 100644
--- a/pkgs/os-specific/linux/light/default.nix
+++ b/pkgs/os-specific/linux/light/default.nix
@@ -1,12 +1,19 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, coreutils }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  autoreconfHook,
+  coreutils,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "1.2.2";
   pname = "light";
   src = fetchFromGitHub {
     owner = "haikarainen";
     repo = "light";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     sha256 = "1a70zcf88ifsnwll486aicjnh48zisdf8f7vi34ihw61kdadsq9s";
   };
 
@@ -36,7 +43,10 @@ stdenv.mkDerivation rec {
     homepage = "https://haikarainen.github.io/light/";
     license = lib.licenses.gpl3;
     mainProgram = "light";
-    maintainers = with lib.maintainers; [ puffnfresh dtzWill ];
+    maintainers = with lib.maintainers; [
+      puffnfresh
+      dtzWill
+    ];
     platforms = lib.platforms.linux;
   };
-}
+})
