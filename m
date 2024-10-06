From: "Alice Carroll" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: refactor
Date: Sun, 06 Oct 2024 19:10:32 +0000
Message-ID: <346927.patch.caa2456c2942@nixpkgs.nixlore.dev>
In-Reply-To: <346927@nixpkgs.nixlore.dev>
References: <346927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346927/commits/caa2456c294249c30c051708afb2fcc5ab0a8ca7
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use `fetchFromGitHub` instead of downloading from redis.io
- use `fetchpatch2` instead of `fetchurl` and `fetchpatch`
- use `optional` instead of `optionals` in several places
- remove `with lib;`
- enable `tlsSupport` by default
- format with `nixfmt-rfc-style`
- remove `preBuild` which does not have any motivation behind
- add `which` and `python3` to `nativeBuildInputs`
---
 pkgs/by-name/re/redis/package.nix | 48 +++++++++++++++----------------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 8e6b697aaa39..a4fb60840ed0 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  fetchpatch2,
   lua,
   jemalloc,
   pkg-config,
@@ -10,12 +11,12 @@
   which,
   ps,
   getconf,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   systemd,
-  # dependency ordering is broken at the moment when building with openssl
-  tlsSupport ? !stdenv.hostPlatform.isStatic,
   openssl,
+  python3,
 
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  tlsSupport ? true,
   # Using system jemalloc fixes cross-compilation and various setups.
   # However the experimental 'active defragmentation' feature of redis requires
   # their custom patched version of jemalloc.
@@ -26,30 +27,29 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "redis";
   version = "7.2.7";
 
-  src = fetchurl {
-    url = "https://download.redis.io/releases/redis-${finalAttrs.version}.tar.gz";
-    hash = "sha256-csCB47jPrnFEJz0m12c28IMZAAr0bAFRXK1dKXZc6tU=";
+  src = fetchFromGitHub {
+    owner = "redis";
+    repo = "redis";
+    rev = finalAttrs.version;
+    hash = "sha256-WZ89BUm3zz6n0dZKyODHCyMGExbqaPJJ1qxLvJKUSDI=";
   };
 
-  patches = lib.optionals useSystemJemalloc [
-    # use system jemalloc
-    (fetchurl {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/redis/-/raw/102cc861713c796756abd541bf341a4512eb06e6/redis-5.0-use-system-jemalloc.patch";
-      hash = "sha256-VPRfoSnctkkkzLrXEWQX3Lh5HmZaCXoJafyOG007KzM=";
-    })
-  ];
+  patches = lib.optional useSystemJemalloc (fetchpatch2 {
+    url = "https://gitlab.archlinux.org/archlinux/packaging/packages/redis/-/raw/102cc861713c796756abd541bf341a4512eb06e6/redis-5.0-use-system-jemalloc.patch";
+    hash = "sha256-A9qp+PWQRuNy/xmv9KLM7/XAyL7Tzkyn0scpVCGngcc=";
+  });
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    which
+    python3
+  ];
 
   buildInputs =
     [ lua ]
     ++ lib.optional useSystemJemalloc jemalloc
     ++ lib.optional withSystemd systemd
-    ++ lib.optionals tlsSupport [ openssl ];
-
-  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace src/Makefile --replace "-flto" ""
-  '';
+    ++ lib.optional tlsSupport openssl;
 
   # More cross-compiling fixes.
   makeFlags =
@@ -101,13 +101,13 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests.redis = nixosTests.redis;
   passthru.serverBin = "redis-server";
 
-  meta = with lib; {
+  meta = {
     homepage = "https://redis.io";
     description = "Open source, advanced key-value store";
-    license = licenses.bsd3;
-    platforms = platforms.all;
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
     changelog = "https://github.com/redis/redis/raw/${finalAttrs.version}/00-RELEASENOTES";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       berdario
       globin
     ];
