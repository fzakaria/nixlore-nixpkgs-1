From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] otus-lisp: use finalAttrs pattern
Date: Sun, 26 Nov 2023 14:45:41 +0000
Message-ID: <270157.patch.196dbefbaa56@nixpkgs.nixlore.dev>
In-Reply-To: <270157@nixpkgs.nixlore.dev>
References: <270157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270157/commits/196dbefbaa56481ea99ad3d7346a9d77951482ca
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otus-lisp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ot/otus-lisp/package.nix b/pkgs/by-name/ot/otus-lisp/package.nix
index e122b601b71a..ba51c417fdb8 100644
--- a/pkgs/by-name/ot/otus-lisp/package.nix
+++ b/pkgs/by-name/ot/otus-lisp/package.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchFromGitHub, xxd }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "otus-lisp";
   version = "2.5";
 
   src = fetchFromGitHub {
     owner = "yuriy-chumak";
     repo = "ol";
-    rev = version;
-    sha256 = "sha256-xwn2cvtw3co7MJ4J0FraEtZhKWVaaaoJYMrohyFF+us=";
+    rev = finalAttrs.version;
+    hash = "sha256-xwn2cvtw3co7MJ4J0FraEtZhKWVaaaoJYMrohyFF+us=";
   };
 
   nativeBuildInputs = [ xxd ];
@@ -23,4 +23,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ nagy ];
     mainProgram = "ol";
   };
-}
+})
