From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] windows.mingw_w64*: 11.0.1 -> 12.0.0
Date: Fri, 16 Aug 2024 09:09:04 +0000
Message-ID: <335067.patch.14e440390afe@nixpkgs.nixlore.dev>
In-Reply-To: <335067@nixpkgs.nixlore.dev>
References: <335067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335067/commits/14e440390afe2418b3004afbd6b5ae27ad0db7fd
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.mingw-w64.org/changelog/#v1200-2024-05-29

Only notable change for our purposes is UCRT now being the default, so
either it or MSVCRT must be explicitly passed
---
 pkgs/os-specific/windows/mingw-w64/default.nix | 9 ++++++++-
 pkgs/os-specific/windows/mingw-w64/headers.nix | 4 ++--
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/windows/mingw-w64/default.nix b/pkgs/os-specific/windows/mingw-w64/default.nix
index ed09a560d42b..1d23bab70692 100644
--- a/pkgs/os-specific/windows/mingw-w64/default.nix
+++ b/pkgs/os-specific/windows/mingw-w64/default.nix
@@ -4,8 +4,14 @@
   windows,
   autoreconfHook,
   mingw_w64_headers,
+  crt ? stdenv.hostPlatform.libc,
 }:
 
+assert lib.assertOneOf "crt" crt [
+  "msvcrt"
+  "ucrt"
+];
+
 stdenv.mkDerivation {
   pname = "mingw-w64";
   inherit (mingw_w64_headers) version src meta;
@@ -18,7 +24,8 @@ stdenv.mkDerivation {
   configureFlags = [
     "--enable-idl"
     "--enable-secure-api"
-  ] ++ lib.optionals (stdenv.targetPlatform.libc == "ucrt") [ "--with-default-msvcrt=ucrt" ];
+    "--with-default-msvcrt=${crt}"
+  ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/os-specific/windows/mingw-w64/headers.nix b/pkgs/os-specific/windows/mingw-w64/headers.nix
index aec85256545e..daae7ee0aa42 100644
--- a/pkgs/os-specific/windows/mingw-w64/headers.nix
+++ b/pkgs/os-specific/windows/mingw-w64/headers.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mingw_w64-headers";
-  version = "11.0.1";
+  version = "12.0.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/mingw-w64/mingw-w64-v${finalAttrs.version}.tar.bz2";
-    hash = "sha256-P2a84Gnui+10OaGhPafLkaXmfqYXDyExesf1eUYl7hA=";
+    hash = "sha256-zEGJiqxLbo3Vz/1zMbnZUVuRLfRCCjphK16ilVu+7S8=";
   };
 
   preConfigure = ''
