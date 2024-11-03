From: "Antonio" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regripper: update-2023-07-23 -> 0-unstable-2024-11-02
Date: Sun, 03 Nov 2024 13:32:03 +0000
Message-ID: <353377.patch.aebe9a354b7b@nixpkgs.nixlore.dev>
In-Reply-To: <353377@nixpkgs.nixlore.dev>
References: <353377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353377/commits/aebe9a354b7b5783ec1130ff24ea98b6b2e4ad8a
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regripper/package.nix | 30 +++++++++++++--------------
 1 file changed, 14 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/re/regripper/package.nix b/pkgs/by-name/re/regripper/package.nix
index a26a00a41d37..ac5405d72fda 100644
--- a/pkgs/by-name/re/regripper/package.nix
+++ b/pkgs/by-name/re/regripper/package.nix
@@ -1,29 +1,27 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, perl
-, perlPackages
-, runtimeShell
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  perl,
+  perlPackages,
+  runtimeShell,
 }:
 
 stdenv.mkDerivation rec {
   pname = "regripper";
-  version = "unstable-2023-07-23";
+  version = "0-unstable-2024-11-02";
 
   src = fetchFromGitHub {
     owner = "keydet89";
     repo = "RegRipper3.0";
-    rev = "cee174fb6f137b14c426e97d17945ddee0d31051";
-    hash = "sha256-vejIRlcVjxQJpxJabJJcljODYr+lLJjYINVtAPObvkQ=";
+    rev = "89f3cac57e10bce1a79627e6038353e8e8a0c378";
+    hash = "sha256-dW3Gr4HQH484i47Bg+CEnBYoGQQRMBJr88+YeuU+iV4=";
   };
 
-  propagatedBuildInputs = [ perl perlPackages.ParseWin32Registry ];
-
-  postPatch = ''
-    substituteInPlace rip.pl rr.pl \
-      --replace \"plugins/\" \"$out/share/regripper/plugins/\" \
-      --replace \"plugins\" \"$out/share/regripper/plugins\"
-  '';
+  propagatedBuildInputs = [
+    perl
+    perlPackages.ParseWin32Registry
+  ];
 
   installPhase = ''
     runHook preInstall
