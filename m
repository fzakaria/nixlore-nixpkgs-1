From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcap: disable go for unsupported host platforms
Date: Fri, 30 May 2025 13:02:26 +0000
Message-ID: <412336.patch.1fb006101d53@nixpkgs.nixlore.dev>
In-Reply-To: <412336@nixpkgs.nixlore.dev>
References: <412336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412336/commits/1fb006101d53fbde475347df9bca845813bc6484
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example: s390-linux.

I've also changed meta.available to lib.meta.availableOn, as
meta.available has very confusing behaviour when cross compiling.
---
 pkgs/by-name/li/libcap/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcap/package.nix b/pkgs/by-name/li/libcap/package.nix
index 353e12cdb455..c15cb447278a 100644
--- a/pkgs/by-name/li/libcap/package.nix
+++ b/pkgs/by-name/li/libcap/package.nix
@@ -8,7 +8,8 @@
   usePam ? !isStatic,
   pam ? null,
   isStatic ? stdenv.hostPlatform.isStatic,
-  withGo ? pkgsBuildHost.go.meta.available,
+  go,
+  withGo ? lib.meta.availableOn stdenv.buildPlatform go && stdenv.hostPlatform.go.GOARCH != null,
 
   # passthru.tests
   bind,
@@ -47,7 +48,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = lib.optionals withGo [
-    pkgsBuildHost.go
+    go
   ];
 
   buildInputs = lib.optional usePam pam;
