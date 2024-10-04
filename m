From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/30] guile-hall: refactor
Date: Fri, 04 Oct 2024 16:38:26 +0000
Message-ID: <346464.patch.ee17e920bded@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/ee17e920bded8a7e6eda5461b6f529c39aedd524
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-hall/package.nix | 27 +++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gu/guile-hall/package.nix b/pkgs/by-name/gu/guile-hall/package.nix
index 3c57fb4da8ce..4a7ae9bef5d6 100644
--- a/pkgs/by-name/gu/guile-hall/package.nix
+++ b/pkgs/by-name/gu/guile-hall/package.nix
@@ -1,5 +1,14 @@
-{ lib, stdenv, fetchFromGitLab, autoreconfHook, pkg-config
-, texinfo, makeWrapper, guile, guile-config }:
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+  pkg-config,
+  texinfo,
+  makeWrapper,
+  guile,
+  guile-config,
+}:
 
 stdenv.mkDerivation rec {
   pname = "guile-hall";
@@ -12,9 +21,17 @@ stdenv.mkDerivation rec {
     hash = "sha256-TUCN8kW44X6iGbSJURurcz/Tc2eCH1xgmXH1sMOMOXs=";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config texinfo makeWrapper ];
-
-  buildInputs = [ guile guile-config ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    texinfo
+    makeWrapper
+  ];
+
+  buildInputs = [
+    guile
+    guile-config
+  ];
 
   enableParallelBuilding = true;
 
