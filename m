From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zegrapher: unbreak by pinning boost
Date: Fri, 02 May 2025 22:50:36 +0000
Message-ID: <403772.patch.1356199cd36f@nixpkgs.nixlore.dev>
In-Reply-To: <403772@nixpkgs.nixlore.dev>
References: <403772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403772/commits/1356199cd36fee288f24ebc32ffc011bf1e9fd4b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/295089893
---
 pkgs/by-name/ze/zegrapher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zegrapher/package.nix b/pkgs/by-name/ze/zegrapher/package.nix
index fa39de2eb551..73043d207399 100644
--- a/pkgs/by-name/ze/zegrapher/package.nix
+++ b/pkgs/by-name/ze/zegrapher/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  boost,
+  boost186,
   fetchFromGitHub,
   qt5,
   stdenv,
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boost
+    boost186
   ];
 
   strictDeps = true;
