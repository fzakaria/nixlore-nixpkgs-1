From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xh: add versionCheckHook
Date: Thu, 22 May 2025 21:48:06 +0000
Message-ID: <409911.patch.e13c1026dc25@nixpkgs.nixlore.dev>
In-Reply-To: <409911@nixpkgs.nixlore.dev>
References: <409911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409911/commits/e13c1026dc25b8c9fdc11faf342196272f322b3a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xh/xh/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xh/xh/package.nix b/pkgs/by-name/xh/xh/package.nix
index a3b255075dcd..12d74d2272f4 100644
--- a/pkgs/by-name/xh/xh/package.nix
+++ b/pkgs/by-name/xh/xh/package.nix
@@ -7,6 +7,7 @@
   withNativeTls ? true,
   stdenv,
   openssl,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -59,6 +60,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     $out/bin/xhs --help > /dev/null
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
   meta = {
     description = "Friendly and fast tool for sending HTTP requests";
     homepage = "https://github.com/ducaale/xh";
