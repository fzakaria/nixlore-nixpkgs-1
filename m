From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] afuse: format
Date: Mon, 04 Nov 2024 22:59:21 +0000
Message-ID: <353727.patch.9da04cc7dbad@nixpkgs.nixlore.dev>
In-Reply-To: <353727@nixpkgs.nixlore.dev>
References: <353727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353727/commits/9da04cc7dbadb156efa0aeba2e8d0f3fb75a874b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/afuse/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/afuse/default.nix b/pkgs/os-specific/linux/afuse/default.nix
index 33d950b76cd6..587f1305741f 100644
--- a/pkgs/os-specific/linux/afuse/default.nix
+++ b/pkgs/os-specific/linux/afuse/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, fuse }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  autoreconfHook,
+  fuse,
+}:
 
 stdenv.mkDerivation rec {
   pname = "afuse";
@@ -11,7 +18,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-KpysJRvDx+12BSl9pIGRqbJAM4W1NbzxMgDycGCr2RM=";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
   buildInputs = [ fuse ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
