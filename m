From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_043/100]_zlog:_1.2.17_=E2=86=92_1.2.18?=
Date: Mon, 03 Mar 2025 09:18:35 +0000
Message-ID: <386652.patch.4e395172e417@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/4e395172e417c09ceed10a4aa930fecf18f76b82
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8ecd404e604cf8d4bbd1bdbd8142566d66ebad1)
---
 pkgs/by-name/zl/zlog/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/zl/zlog/package.nix b/pkgs/by-name/zl/zlog/package.nix
index 9054ae1a6a54..75faa879f64e 100644
--- a/pkgs/by-name/zl/zlog/package.nix
+++ b/pkgs/by-name/zl/zlog/package.nix
@@ -2,28 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.2.17";
+  version = "1.2.18";
   pname = "zlog";
 
   src = fetchFromGitHub {
     owner = "HardySimpson";
     repo = pname;
     rev = version;
-    sha256 = "sha256-ckpDMRLxObpl8N539DC5u2bPpmD7jM+KugurUfta6tg=";
+    hash = "sha256-79yyOGKgqUR1KI2+ngZd7jfVcz4Dw1IxaYfBJyjsxYc=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2024-22857.patch";
-      url = "https://github.com/HardySimpson/zlog/commit/c47f781a9f1e9604f5201e27d046d925d0d48ac4.patch";
-      hash = "sha256-3FAAHJ2R/OpNpErWXptjEh0x370/jzvK2VhuUuyaOjE=";
-    })
-  ];
-
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -33,7 +24,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Reliable, high-performance, thread safe, flexible, clear-model, pure C logging library";
     homepage = "https://hardysimpson.github.io/zlog/";
-    license = licenses.lgpl21;
+    license = licenses.asl20;
     maintainers = [ maintainers.matthiasbeyer ];
     mainProgram = "zlog-chk-conf";
     platforms = platforms.unix;
