From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncdu: 2.8 -> 2.8.2
Date: Sun, 01 Jun 2025 01:14:42 +0000
Message-ID: <412793.patch.02ed91b676d4@nixpkgs.nixlore.dev>
In-Reply-To: <412793@nixpkgs.nixlore.dev>
References: <412793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412793/commits/02ed91b676d4fbdd50a7451b0a6535cf6edc63f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://dev.yorhel.nl/ncdu/changes2 for changes.

(cherry picked from commit af498b1e5cdd581327a031a5c8300b87df164f8d)
---
 pkgs/tools/misc/ncdu/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
index 833592f8132d..1bcecae210ba 100644
--- a/pkgs/tools/misc/ncdu/default.nix
+++ b/pkgs/tools/misc/ncdu/default.nix
@@ -7,17 +7,18 @@
   zig_0_14,
   zstd,
   installShellFiles,
+  versionCheckHook,
   testers,
   pie ? stdenv.hostPlatform.isDarwin,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ncdu";
-  version = "2.8";
+  version = "2.8.2";
 
   src = fetchurl {
     url = "https://dev.yorhel.nl/download/ncdu-${finalAttrs.version}.tar.gz";
-    hash = "sha256-qmFXb37J/fUyyxeBQu9bMqrUJWdwWZLPPg0cb+fjjkA=";
+    hash = "sha256-Ai+nZdNaeXl6zcgMgxcH30PJo7pg0a4+bqTMG3osAT0=";
   };
 
   nativeBuildInputs = [
@@ -37,6 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
     installManPage ncdu.1
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   passthru.tests.version = testers.testVersion {
     package = finalAttrs.finalPackage;
   };
