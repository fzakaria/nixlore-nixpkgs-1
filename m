From: "mg95" <66237187+themg95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] use stdenv.isAarch64 instead of system to check arch
Date: Fri, 27 Sep 2024 08:34:52 +0000
Message-ID: <344837.patch.ee54cba3c428@nixpkgs.nixlore.dev>
In-Reply-To: <344837@nixpkgs.nixlore.dev>
References: <344837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344837/commits/ee54cba3c428872848b871c10d2e7feab4309853
X-GitHub-Login: themg95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotube/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
index 1876e5cd9d07..3a065c1e995c 100644
--- a/pkgs/by-name/sp/spotube/package.nix
+++ b/pkgs/by-name/sp/spotube/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  system,
 
   autoPatchelfHook,
   dpkg,
@@ -77,12 +76,13 @@ let
     '';
   };
 
-  arch = if system == "x86_64-linux" then "x86_64" else "aarch64";
+  arch = if stdenv.isAarch64 then "aarch64" else "x86_64";
   hash =
-    if system == "x86_64-linux" then
-      "sha256-R/yHXx29T/7NNc1L1AmevzXp1k98qnmvOEd3cfSlJuA="
+    if stdenv.isAarch64 then
+      "sha256-s7wrt/7whAvaF0m15bxqhd6g8I7E+tRYLJYrHpTaiwc="
+
     else
-      "sha256-s7wrt/7whAvaF0m15bxqhd6g8I7E+tRYLJYrHpTaiwc=";
+      "sha256-R/yHXx29T/7NNc1L1AmevzXp1k98qnmvOEd3cfSlJuA=";
 
   linux = stdenv.mkDerivation {
     inherit pname version meta;
