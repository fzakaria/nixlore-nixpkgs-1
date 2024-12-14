From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windows.mingw_w64_headers: fix building against msvcrt
Date: Sat, 14 Dec 2024 11:31:09 +0000
Message-ID: <365167.patch.b663881a0d97@nixpkgs.nixlore.dev>
In-Reply-To: <365167@nixpkgs.nixlore.dev>
References: <365167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365167/commits/b663881a0d97be29424020687ad98fd009977ec4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously we relied on the default CRT selected by upstream. This
broke builds against MSVCRT starting with 12.0, as the default was
changed to UCRT

We can instead manually configure the CRT based on our `stdenv` to
ensure there is no discrepancy between the CRT we want to use and that
being targeted by the build

(cherry picked from commit 6f73c037aadacd6631c5cbcff85ea676772d5ea7)
---
 pkgs/os-specific/windows/mingw-w64/headers.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/windows/mingw-w64/headers.nix b/pkgs/os-specific/windows/mingw-w64/headers.nix
index daae7ee0aa42..34d9a37b6217 100644
--- a/pkgs/os-specific/windows/mingw-w64/headers.nix
+++ b/pkgs/os-specific/windows/mingw-w64/headers.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  crt ? stdenvNoCC.hostPlatform.libc,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -13,6 +14,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-zEGJiqxLbo3Vz/1zMbnZUVuRLfRCCjphK16ilVu+7S8=";
   };
 
+  configureFlags = [
+    (lib.withFeatureAs true "default-msvcrt" crt)
+  ];
+
   preConfigure = ''
     cd mingw-w64-headers
   '';
