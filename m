From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uasm: mark as broken in darwin
Date: Sat, 28 Dec 2024 12:33:10 +0000
Message-ID: <368803.patch.39b7652cf1b0@nixpkgs.nixlore.dev>
In-Reply-To: <368803@nixpkgs.nixlore.dev>
References: <368803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368803/commits/39b7652cf1b08cd012e7735d48c0cae95525f898
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ua/uasm/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ua/uasm/package.nix b/pkgs/by-name/ua/uasm/package.nix
index 70fff1e01afb..24450ee9ccd2 100644
--- a/pkgs/by-name/ua/uasm/package.nix
+++ b/pkgs/by-name/ua/uasm/package.nix
@@ -6,7 +6,10 @@
   uasm,
 }:
 
-gcc13Stdenv.mkDerivation rec {
+let
+  stdenv = gcc13Stdenv;
+in
+stdenv.mkDerivation rec {
   pname = "uasm";
   version = "2.57";
 
@@ -25,7 +28,7 @@ gcc13Stdenv.mkDerivation rec {
     else
       "Makefile-Linux-GCC-64.mak";
 
-  makeFlags = [ "CC=${gcc13Stdenv.cc.targetPrefix}cc" ];
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
   installPhase = ''
     runHook preInstall
@@ -49,5 +52,6 @@ gcc13Stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ thiagokokada ];
     license = licenses.watcom;
+    broken = stdenv.isDarwin;
   };
 }
