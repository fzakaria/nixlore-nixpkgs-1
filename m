From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] yosys: 0.47 -> 0.48
Date: Sun, 08 Dec 2024 17:48:41 +0000
Message-ID: <363303.patch.1ce752322748@nixpkgs.nixlore.dev>
In-Reply-To: <363303@nixpkgs.nixlore.dev>
References: <363303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363303/commits/1ce7523227482e0a286e6c49f2478e4b0ae22474
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

r-ryantm couldn't perform this update automatically because the tag
names seem to have changed from `0.x` to `v0.x`.

Yosys's test suite also now seems to rely on gtkwave for `vcd2fst`.
---
 pkgs/development/compilers/yosys/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/yosys/default.nix b/pkgs/development/compilers/yosys/default.nix
index ff0b276bebb4..3e9597a6ed29 100644
--- a/pkgs/development/compilers/yosys/default.nix
+++ b/pkgs/development/compilers/yosys/default.nix
@@ -5,6 +5,7 @@
   boost,
   fetchFromGitHub,
   flex,
+  gtkwave,
   libffi,
   makeWrapper,
   pkg-config,
@@ -80,13 +81,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "yosys";
-  version = "0.47";
+  version = "0.48";
 
   src = fetchFromGitHub {
     owner = "YosysHQ";
     repo = "yosys";
-    rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-9u9aAPTZyt9vzZwryor3GRCGzs/mu2/XtM0XzV7uHfk=";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-LzBx1bxpiPOiRTPgBcjNnuQemZG5xfvtA/NgqUib/6g=";
     fetchSubmodules = true;
     leaveDotGit = true;
     postFetch = ''
@@ -160,7 +161,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkTarget = "test";
   doCheck = true;
-  nativeCheckInputs = [ iverilog ];
+  nativeCheckInputs = [
+    gtkwave
+    iverilog
+  ];
 
   setupHook = ./setup-hook.sh;
 
