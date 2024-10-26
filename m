From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stfl: 0.24 -> 0.24-unstable-2021-11-29
Date: Sat, 26 Oct 2024 18:14:49 +0000
Message-ID: <351499.patch.bd6feec224fd@nixpkgs.nixlore.dev>
In-Reply-To: <351499@nixpkgs.nixlore.dev>
References: <351499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351499/commits/bd6feec224fdf2f44b99d33304905bc3c6a5aa15
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update repo to https://github.com/newsboat/stfl as previous is no longer
available
---
 pkgs/development/libraries/stfl/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/stfl/default.nix b/pkgs/development/libraries/stfl/default.nix
index fe6278a1d78b..db1b0200cd91 100644
--- a/pkgs/development/libraries/stfl/default.nix
+++ b/pkgs/development/libraries/stfl/default.nix
@@ -1,12 +1,14 @@
-{ lib, stdenv, fetchurl, ncurses }:
+{ lib, stdenv, fetchFromGitHub, ncurses }:
 
 stdenv.mkDerivation rec {
   pname = "stfl";
-  version = "0.24";
+  version = "0.24-unstable-2021-11-29";
 
-  src = fetchurl {
-    url = "http://www.clifford.at/stfl/stfl-${version}.tar.gz";
-    sha256 = "1460d5lc780p3q38l3wc9jfr2a7zlyrcra0li65aynj738cam9yl";
+  src = fetchFromGitHub {
+    owner ="newsboat";
+    repo = "stfl";
+    rev = "c2c10b8a50fef613c0aacdc5d06a0fa610bf79e9";
+    hash = "sha256-os1yQ6o4m7yBiEZQIPP64diRleIr7FtuQucUbWs4A6k=";
   };
 
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
