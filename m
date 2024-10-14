From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] r3ctl: use stdenv.mkDerivation
Date: Mon, 14 Oct 2024 17:14:17 +0000
Message-ID: <348577.patch.9f0e002ec1bf@nixpkgs.nixlore.dev>
In-Reply-To: <348577@nixpkgs.nixlore.dev>
References: <348577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348577/commits/9f0e002ec1bfbd5b41d52fb72c91d5bc3b8c4562
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/r3ctl/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/r3ctl/default.nix b/pkgs/tools/misc/r3ctl/default.nix
index bc0c7837e2a9..df2665dfcf7b 100644
--- a/pkgs/tools/misc/r3ctl/default.nix
+++ b/pkgs/tools/misc/r3ctl/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ stdenv
+, lib
 , qt5
 , qtbase
 , qttools
@@ -7,7 +8,7 @@
 , fetchFromGitHub
 }:
 
-qt5.mkDerivation {
+stdenv.mkDerivation {
   pname = "r3ctl";
   version = "a82cb5b3123224e706835407f21acea9dc7ab0f0";
 
