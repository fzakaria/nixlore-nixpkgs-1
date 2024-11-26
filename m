From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libmamba: 1.5.8 -> 2.0.4
Date: Tue, 26 Nov 2024 11:27:43 +0000
Message-ID: <359244.patch.d1543c4cb993@nixpkgs.nixlore.dev>
In-Reply-To: <359244@nixpkgs.nixlore.dev>
References: <359244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359244/commits/d1543c4cb9934e3bff0e6a0279424334b8e876c6
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmamba/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
index 435d15c34a5d..3b235a23135e 100644
--- a/pkgs/by-name/li/libmamba/package.nix
+++ b/pkgs/by-name/li/libmamba/package.nix
@@ -14,22 +14,26 @@
   curl,
   libarchive,
   zstd,
+  nix-update-script,
   bzip2,
   python3Packages,
 }:
-stdenv.mkDerivation rec {
+
+stdenv.mkDerivation (finalAttrs:{
   pname = "libmamba";
-  version = "1.5.8";
+  version = "2.0.4";
   src = fetchFromGitHub {
     owner = "mamba-org";
     repo = "mamba";
-    rev = "libmamba-${version}";
-    hash = "sha256-sxZDlMFoMLq2EAzwBVO++xvU1C30JoIoZXEX/sqkXS0=";
+    rev = "libmamba-${finalAttrs.version}";
+    hash = "sha256-UzuWQOFvp6KFDwcjjiwl0ek7pLuPvOijksUxp+hk/NU=";
   };
+
   nativeBuildInputs = [
     cmake
     python3Packages.python
   ];
+
   buildInputs = [
     fmt
     spdlog
@@ -50,6 +54,8 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "BUILD_SHARED" true)
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Library for the fast Cross-Platform Package Manager";
     homepage = "https://github.com/mamba-org/mamba";
@@ -57,4 +63,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.ericthemagician ];
   };
-}
+})
