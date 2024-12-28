From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] uasm: switch to gcc13Stdenv
Date: Sat, 28 Dec 2024 17:04:39 +0000
Message-ID: <368864.patch.69c42fccc0f3@nixpkgs.nixlore.dev>
In-Reply-To: <368864@nixpkgs.nixlore.dev>
References: <368864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368864/commits/69c42fccc0f388effc7f7e3483b51ea4e6302f93
X-GitHub-Login: IliyanKostov9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ua/uasm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ua/uasm/package.nix b/pkgs/by-name/ua/uasm/package.nix
index 3dc47e5ccbc0..2477abf981cc 100644
--- a/pkgs/by-name/ua/uasm/package.nix
+++ b/pkgs/by-name/ua/uasm/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
-  stdenv,
+  gcc13Stdenv,
   fetchFromGitHub,
   fetchpatch,
   testers,
   uasm,
 }:
 
-stdenv.mkDerivation rec {
+gcc13Stdenv.mkDerivation rec {
   pname = "uasm";
   version = "2.56.2";
 
@@ -31,9 +31,9 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  makefile = if stdenv.hostPlatform.isDarwin then "ClangOSX64.mak" else "gccLinux64.mak";
+  makefile = if gcc13Stdenv.hostPlatform.isDarwin then "ClangOSX64.mak" else "gccLinux64.mak";
 
-  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+  makeFlags = [ "CC=${gcc13Stdenv.cc.targetPrefix}cc" ];
 
   installPhase = ''
     runHook preInstall
