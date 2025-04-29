From: "Sakooooo" <78461130+Sakooooo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unnamed-sdvx-clone: fix build failure
Date: Tue, 29 Apr 2025 08:56:15 +0000
Message-ID: <402772.patch.c9c0bffdfc35@nixpkgs.nixlore.dev>
In-Reply-To: <402772@nixpkgs.nixlore.dev>
References: <402772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402772/commits/c9c0bffdfc3557528e1119a1a4d12c34e3b28faa
X-GitHub-Login: Sakooooo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unnamed-sdvx-clone/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
index 5324043fb5d1..1ac3eac42581 100644
--- a/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
+++ b/pkgs/by-name/un/unnamed-sdvx-clone/package.nix
@@ -16,12 +16,13 @@
   curl,
   libcpr,
   rapidjson,
+  libX11,
+  libGL,
   writeShellScriptBin,
   makeDesktopItem,
   lib,
   copyDesktopItems,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "unnamed-sdvx-clone";
   version = "0.6.0";
@@ -54,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     libcpr
     rapidjson
+    libX11
+    libGL
   ];
 
   cmakeFlags = [
