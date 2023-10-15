From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-lint: refactor
Date: Sun, 15 Oct 2023 22:01:16 +0000
Message-ID: <261286.patch.92438f5df208@nixpkgs.nixlore.dev>
In-Reply-To: <261286@nixpkgs.nixlore.dev>
References: <261286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261286/commits/92438f5df2081785072549e00511bb9944a9e8da
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/guile/guile-lint/default.nix        | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/guile/guile-lint/default.nix b/pkgs/development/tools/guile/guile-lint/default.nix
index 6de9e48ae667..1b9f11c8e72d 100644
--- a/pkgs/development/tools/guile/guile-lint/default.nix
+++ b/pkgs/development/tools/guile/guile-lint/default.nix
@@ -1,4 +1,8 @@
-{ lib, stdenv, fetchurl, guile }:
+{ lib
+, stdenv
+, fetchurl
+, guile
+}:
 
 stdenv.mkDerivation rec {
   pname = "guile-lint";
@@ -6,24 +10,27 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.tuxfamily.org/user42/${pname}-${version}.tar.bz2";
-    sha256 = "1gnhnmki05pkmzpbfc07vmb2iwza6vhy75y03bw2x2rk4fkggz2v";
+    hash = "sha256-W/z3piMziy74GsCX4+E26vMoVt0HMLfur/MWEGe10L4=";
   };
 
-  buildInputs = [ guile ];
-
-  unpackPhase = ''tar xjvf "$src" && sourceRoot="$PWD/${pname}-${version}"'';
-
-  prePatch = ''
+  postPatch = ''
     substituteInPlace guile-lint.in --replace \
       "exec guile" "exec ${guile}/bin/guile"
   '';
 
-  doCheck = !stdenv.isDarwin;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    guile
+  ];
+
+  doCheck = true;
 
   meta = with lib; {
     description = "Checks syntax and semantics in a Guile program or module";
     homepage = "https://user42.tuxfamily.org/guile-lint/index.html";
     license = licenses.gpl3Plus;
+    mainProgram = "guile-lint";
     maintainers = with maintainers; [ vyp ];
     platforms = platforms.all;
   };
