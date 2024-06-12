From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] f2fs-tools: build with lz4 lzo
Date: Wed, 12 Jun 2024 11:19:44 +0000
Message-ID: <319300.patch.3597c059c58a@nixpkgs.nixlore.dev>
In-Reply-To: <319300@nixpkgs.nixlore.dev>
References: <319300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319300/commits/3597c059c58ad94f8553426a70852bb0f58e4c5e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to enable compression in sload.f2fs.
---
 pkgs/by-name/f2/f2fs-tools/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/f2/f2fs-tools/package.nix b/pkgs/by-name/f2/f2fs-tools/package.nix
index adb97a3aa222..0c91e41da45f 100644
--- a/pkgs/by-name/f2/f2fs-tools/package.nix
+++ b/pkgs/by-name/f2/f2fs-tools/package.nix
@@ -7,6 +7,8 @@
   libselinux,
   libuuid,
   pkg-config,
+  lz4,
+  lzo,
 }:
 
 stdenv.mkDerivation rec {
@@ -25,6 +27,8 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libselinux
     libuuid
+    lz4
+    lzo
   ];
 
   patches = [
