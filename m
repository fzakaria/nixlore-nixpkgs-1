From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/4]_svt-av1:_2.3.0_=E2=86=92_3.0.2?=
Date: Sun, 23 Feb 2025 00:16:52 +0000
Message-ID: <384375.patch.730c40a5cde8@nixpkgs.nixlore.dev>
In-Reply-To: <384375@nixpkgs.nixlore.dev>
References: <384375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384375/commits/730c40a5cde80ea8c9ff21827ff4a5fa7c011ade
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/AOMediaCodec/SVT-AV1/-/releases/v3.0.2

cpuinfo was added to `buildInputs` as it is no longer bundled.
---
 pkgs/by-name/sv/svt-av1/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1/package.nix b/pkgs/by-name/sv/svt-av1/package.nix
index 5f57b801bd7a..024539227d2e 100644
--- a/pkgs/by-name/sv/svt-av1/package.nix
+++ b/pkgs/by-name/sv/svt-av1/package.nix
@@ -5,6 +5,7 @@
   gitUpdater,
   cmake,
   nasm,
+  cpuinfo,
 
   # for passthru.tests
   ffmpeg,
@@ -12,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "svt-av1";
-  version = "2.3.0";
+  version = "3.0.2";
 
   src = fetchFromGitLab {
     owner = "AOMediaCodec";
     repo = "SVT-AV1";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JMOFWke/qO3cWHuhWJChzaH+sD5AVqYCTTz0Q0+r2AE=";
+    hash = "sha256-WS9awjnJV0ok6ePlLcpHPAr2gsZjbZcdFSDEmyx7vwk=";
   };
 
   nativeBuildInputs = [
@@ -26,6 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
     nasm
   ];
 
+  buildInputs = [
+    cpuinfo
+  ];
+
   cmakeFlags = [
     "-DSVT_AV1_LTO=ON"
   ];
