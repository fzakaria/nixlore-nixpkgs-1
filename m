From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime: reduce bundled dependencies
Date: Mon, 19 Feb 2024 11:08:06 +0000
Message-ID: <289945.patch.3bb588578735@nixpkgs.nixlore.dev>
In-Reply-To: <289945@nixpkgs.nixlore.dev>
References: <289945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289945/commits/3bb588578735e791ee7c4ebf403fd8a9e094f4a7
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-by: Lin Jian <me@linj.tech>
---
 pkgs/development/libraries/librime/default.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/librime/default.nix b/pkgs/development/libraries/librime/default.nix
index 95d88384b79e..3d176f556623 100644
--- a/pkgs/development/libraries/librime/default.nix
+++ b/pkgs/development/libraries/librime/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, cmake, boost, glog, leveldb, marisa, opencc,
-  yaml-cpp, gtest, capnproto, pkg-config, plugins ? [ ] }:
+  yaml-cpp, gtest, capnproto, pkg-config, xorgproto, utf8cpp, plugins ? [ ] }:
 
 let
   copySinglePlugin = plug: "cp -r ${plug} plugins/${plug.name}";
@@ -20,13 +20,25 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-tflWBfH1+1AFvkq0A6mgsKl+jq6m5c83GA56LWxdnlw=";
   };
 
-  nativeBuildInputs = [ cmake pkg-config ];
+  nativeBuildInputs = [ cmake pkg-config utf8cpp ];
 
-  buildInputs = [ boost glog leveldb marisa opencc yaml-cpp gtest capnproto ]
+  buildInputs = [ boost glog leveldb marisa opencc yaml-cpp gtest capnproto
+                  xorgproto ]
               ++ plugins; # for propagated build inputs
 
+  strictDeps = true;
+
+  postPatch = ''
+    rm --recursive --verbose include/{utf8,utf8.h,X11}
+  '';
+
+
   preConfigure = copyPlugins;
 
+  cmakeFlags = [
+    "-DCMAKE_CXX_FLAGS='-I${lib.getDev utf8cpp}/include/utf8cpp'"
+  ];
+
   meta = with lib; {
     homepage    = "https://rime.im/";
     description = "Rime Input Method Engine, the core library";
