From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] megacmd: enable strictDeps
Date: Sat, 12 Dec 2026 12:17:25 +0000
Message-ID: <601306.patch.749a38fe87ab@nixpkgs.nixlore.dev>
In-Reply-To: <601306@nixpkgs.nixlore.dev>
References: <601306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601306/commits/749a38fe87ab1f37eb2da9f8a05b81ecfc756c7d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megacmd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/me/megacmd/package.nix b/pkgs/by-name/me/megacmd/package.nix
index af1aed4b684b..8a02c5be91a7 100644
--- a/pkgs/by-name/me/megacmd/package.nix
+++ b/pkgs/by-name/me/megacmd/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   cmake,
   cryptopp,
   curl,
@@ -73,6 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -94,6 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of mega-* scripts
     cryptopp
     (curl.override { websocketSupport = true; })
     ffmpeg
