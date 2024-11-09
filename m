From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] open-isns: apply nixfmt
Date: Sat, 09 Nov 2024 16:15:15 +0000
Message-ID: <354804.patch.789fc0056a44@nixpkgs.nixlore.dev>
In-Reply-To: <354804@nixpkgs.nixlore.dev>
References: <354804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354804/commits/789fc0056a4489341616bac63ac717219e85d1fa
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-isns/package.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-isns/package.nix b/pkgs/by-name/op/open-isns/package.nix
index 8f892f19ff2c..8488668da2b2 100644
--- a/pkgs/by-name/op/open-isns/package.nix
+++ b/pkgs/by-name/op/open-isns/package.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, pkg-config, meson, ninja, openssl, fetchFromGitHub }:
+{
+  lib,
+  stdenv,
+  pkg-config,
+  meson,
+  ninja,
+  openssl,
+  fetchFromGitHub,
+}:
 
 stdenv.mkDerivation rec {
   pname = "open-isns";
@@ -17,9 +25,18 @@ stdenv.mkDerivation rec {
         --replace-fail "/var/lib" "$out/var/lib" \
   '';
 
-  nativeBuildInputs = [ meson ninja pkg-config ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
   propagatedBuildInputs = [ openssl ];
-  outputs = [ "out" "lib" "dev" "man" ];
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+    "man"
+  ];
 
   configureFlags = [ "--enable-shared" ];
 
