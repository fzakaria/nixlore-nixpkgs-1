From: "Thomas Heijligen" <src@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] gnatprove: Expose SPARKlib through gpr
Date: Tue, 23 Jan 2024 06:55:23 +0000
Message-ID: <283123.patch.8725a040472d@nixpkgs.nixlore.dev>
In-Reply-To: <283123@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123/commits/8725a040472d59e9d674e25224ef6dfa8b50ef4f
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SPARKlib is shipped with gnatprove / spark2014 but the gpr files are in
lib/gnat/. Nix gprbuild cant pick them up there. Link them to a location
where gprbuild can find them.
---
 pkgs/development/libraries/ada/gnatprove/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/ada/gnatprove/default.nix b/pkgs/development/libraries/ada/gnatprove/default.nix
index 4e7c4d964af6..884406d3342e 100644
--- a/pkgs/development/libraries/ada/gnatprove/default.nix
+++ b/pkgs/development/libraries/ada/gnatprove/default.nix
@@ -64,6 +64,10 @@ stdenv.mkDerivation rec {
     ocamlPackages.zarith
   ];
 
+  propagatedBuildInputs = [
+    gprbuild
+  ];
+
   postPatch = ''
     # gnat2why/gnat_src points to the GNAT sources
     tar xf ${gnat.cc.src} gcc-${gnat.cc.version}/gcc/ada
@@ -77,6 +81,8 @@ stdenv.mkDerivation rec {
   installPhase = ''
     make install-all
     cp -a ./install/. $out
+    mkdir $out/share/gpr
+    ln -s $out/lib/gnat/* $out/share/gpr/
   '';
 
   meta = with lib; {
