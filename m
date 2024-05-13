From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] renpy: unbreak by compiling with Cython 0.x
Date: Mon, 13 May 2024 18:39:02 +0000
Message-ID: <311439.patch.8ef2c4f994f8@nixpkgs.nixlore.dev>
In-Reply-To: <311439@nixpkgs.nixlore.dev>
References: <311439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311439/commits/8ef2c4f994f8f294aaab4a89ca30a66331f78961
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ren'Py does not like Cython 3.x :(
See renpy/renpy#5359.
---
 pkgs/development/interpreters/renpy/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/renpy/default.nix b/pkgs/development/interpreters/renpy/default.nix
index 45a3630f7c57..ba4c20e693da 100644
--- a/pkgs/development/interpreters/renpy/default.nix
+++ b/pkgs/development/interpreters/renpy/default.nix
@@ -25,7 +25,9 @@ in stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     makeWrapper
-    python3.pkgs.cython
+    # Ren'Py currently does not compile on Cython 3.x.
+    # See https://github.com/renpy/renpy/issues/5359
+    python3.pkgs.cython_0
     python3.pkgs.setuptools
   ];
 
