From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] zlog: modernize
Date: Mon, 03 Mar 2025 09:18:36 +0000
Message-ID: <386652.patch.0570875d1e69@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/0570875d1e69bb00d802a9864a5a964af1262963
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2a6f8ea83d3007d187c7dc33ce3e5dd45014919)
---
 pkgs/by-name/zl/zlog/package.nix | 25 +++++++++++--------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/zl/zlog/package.nix b/pkgs/by-name/zl/zlog/package.nix
index 75faa879f64e..e8f4b3f8473a 100644
--- a/pkgs/by-name/zl/zlog/package.nix
+++ b/pkgs/by-name/zl/zlog/package.nix
@@ -2,31 +2,28 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  cmake,
 }:
 
-stdenv.mkDerivation rec {
-  version = "1.2.18";
+stdenv.mkDerivation (finalAttrs: {
   pname = "zlog";
+  version = "1.2.18";
 
   src = fetchFromGitHub {
     owner = "HardySimpson";
-    repo = pname;
-    rev = version;
+    repo = "zlog";
+    tag = finalAttrs.version;
     hash = "sha256-79yyOGKgqUR1KI2+ngZd7jfVcz4Dw1IxaYfBJyjsxYc=";
   };
 
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    makeFlagsArray+=(CFLAGS="-Wno-pointer-to-int-cast -Wno-newline-eof")
-  '';
+  nativeBuildInputs = [ cmake ];
 
-  meta = with lib; {
+  meta = {
     description = "Reliable, high-performance, thread safe, flexible, clear-model, pure C logging library";
     homepage = "https://hardysimpson.github.io/zlog/";
-    license = licenses.asl20;
-    maintainers = [ maintainers.matthiasbeyer ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
     mainProgram = "zlog-chk-conf";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
-}
+})
