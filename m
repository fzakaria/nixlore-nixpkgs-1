From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varnish75: apply patch for CVE-2025-30346
Date: Sat, 29 Mar 2025 15:25:03 +0000
Message-ID: <394351.patch.5422963e462a@nixpkgs.nixlore.dev>
In-Reply-To: <394351@nixpkgs.nixlore.dev>
References: <394351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394351/commits/5422963e462a52f3ab1043e050c0009de3b95b49
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://varnish-cache.org/security/VSV00015.html
---
 pkgs/servers/varnish/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index d1d67d74b153..17bc57781e69 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pcre,
   pcre2,
   jemalloc,
@@ -23,6 +24,7 @@ let
     {
       version,
       hash,
+      patches ? [ ],
       extraNativeBuildInputs ? [ ],
     }:
     stdenv.mkDerivation rec {
@@ -34,6 +36,8 @@ let
         inherit hash;
       };
 
+      inherit patches;
+
       nativeBuildInputs = with python3.pkgs; [
         pkg-config
         docutils
@@ -98,5 +102,12 @@ in
   varnish75 = common {
     version = "7.5.0";
     hash = "sha256-/KYbmDE54arGHEVG0SoaOrmAfbsdgxRXHjFIyT/3K10=";
+    patches = [
+      (fetchpatch {
+        name = "CVE-2025-30346.patch";
+        url = "https://github.com/varnishcache/varnish-cache/commit/a9640a13276048815cc51a12cda2603f4d4444e4.patch";
+        hash = "sha256-hzm09GMB7WLGp6zyqgMkxm9tJwUT9bRnEAPrX47v3e8=";
+      })
+    ];
   };
 }
