From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librime: enable librime-octagram plugin by default
Date: Fri, 19 Jul 2024 10:26:14 +0000
Message-ID: <328396.patch.ec200dd8c6ab@nixpkgs.nixlore.dev>
In-Reply-To: <328396@nixpkgs.nixlore.dev>
References: <328396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328396/commits/ec200dd8c6ab93d45f1fcab5b7b7b15f1458a7e1
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow ArchLinux[1] and Debian[2].

[1]: https://gitlab.archlinux.org/archlinux/packaging/packages/librime/-/blob/main/PKGBUILD
[2]: https://packages.debian.org/bookworm/librime-plugin-octagram
---
 pkgs/development/libraries/librime/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/librime/default.nix b/pkgs/development/libraries/librime/default.nix
index 73c335d00e15..6ff2abb11de9 100644
--- a/pkgs/development/libraries/librime/default.nix
+++ b/pkgs/development/libraries/librime/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchFromGitHub, cmake, boost, glog, leveldb, marisa, opencc,
-  yaml-cpp, gtest, capnproto, pkg-config, librime-lua, plugins ? [ librime-lua ] }:
+  yaml-cpp, gtest, capnproto, pkg-config, librime-lua, librime-octagram,
+  plugins ? [ librime-lua librime-octagram ] }:
 
 let
   copySinglePlugin = plug: "cp -r ${plug} plugins/${plug.name}";
