From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_006/100]_ocamlPackages.findlib:_1.9.7_=E2=86=92_1.9.8?=
Date: Sun, 29 Dec 2024 19:11:55 +0000
Message-ID: <369214.patch.397e5167bd8d@nixpkgs.nixlore.dev>
In-Reply-To: <369214@nixpkgs.nixlore.dev>
References: <369214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369214/commits/397e5167bd8df73841f3b5c886a693ef7b275b91
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3d20b485d9acfe4290c0296f0d75d7d8d2c2520a)
---
 pkgs/development/tools/ocaml/findlib/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
index 283d6a4deb7a..e8a821fcd59a 100644
--- a/pkgs/development/tools/ocaml/findlib/default.nix
+++ b/pkgs/development/tools/ocaml/findlib/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ocaml${ocaml.version}-findlib";
-  version = "1.9.7";
+  version = "1.9.8";
 
   src = fetchurl {
     url = "http://download.camlcity.org/download/findlib-${version}.tar.gz";
-    hash = "sha256-zNgiAI8bh6vVahL/f0rxlaDNouO8AROSF3miBcl5Hik=";
+    hash = "sha256-ZiyRD3dOn+46GcTgV/OAWBqy/E7lLaR2EwSsnDG4hp0=";
   };
 
   nativeBuildInputs = [ ocaml ];
@@ -14,10 +14,6 @@ stdenv.mkDerivation rec {
 
   patches = [ ./ldconf.patch ./install_topfind.patch ];
 
-  postPatch = ''
-    substituteInPlace src/bytes/Makefile --replace-warn OCAMLOPT_SHARED OCAMLOPT
-  '';
-
   dontAddPrefix=true;
   dontAddStaticConfigureFlags = true;
   configurePlatforms = [];
