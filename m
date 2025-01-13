From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcap: use correct cross golang cross compiler
Date: Mon, 13 Jan 2025 04:58:27 +0000
Message-ID: <373364.patch.da3c625f7c5b@nixpkgs.nixlore.dev>
In-Reply-To: <373364@nixpkgs.nixlore.dev>
References: <373364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373364/commits/da3c625f7c5bbaa52af4abc4965da8f82b7315ec
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcap/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
index a15873a49c02..f648e896d262 100644
--- a/pkgs/by-name/li/libcap/package.nix
+++ b/pkgs/by-name/li/libcap/package.nix
@@ -1,7 +1,8 @@
 { stdenv, lib, buildPackages, fetchurl, runtimeShell
+, pkgsBuildHost
 , usePam ? !isStatic, pam ? null
 , isStatic ? stdenv.hostPlatform.isStatic
-, withGo ? go.meta.available, go
+, withGo ? pkgsBuildHost.go.meta.available
 
 # passthru.tests
 , bind
@@ -35,7 +36,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = lib.optionals withGo [
-    go
+    pkgsBuildHost.go
   ];
 
   buildInputs = lib.optional usePam pam;
@@ -50,8 +51,8 @@ stdenv.mkDerivation rec {
     "GOLANG=yes"
     ''GOCACHE=''${TMPDIR}/go-cache''
     "GOFLAGS=-trimpath"
-    "GOARCH=${go.GOARCH}"
-    "GOOS=${go.GOOS}"
+    "GOARCH=${pkgsBuildHost.go.GOARCH}"
+    "GOOS=${pkgsBuildHost.go.GOOS}"
   ] ++ lib.optionals isStatic [ "SHARED=no" "LIBCSTATIC=yes" ];
 
   postPatch = ''
@@ -87,7 +88,7 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   disallowedReferences = lib.optionals withGo [
-    go
+    pkgsBuildHost.go
   ];
 
   passthru.tests = {
