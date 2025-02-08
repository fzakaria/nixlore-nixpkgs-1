From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maxima: don't create dangling symlink
Date: Sat, 08 Feb 2025 17:03:33 +0000
Message-ID: <380404.patch.f19d42e74214@nixpkgs.nixlore.dev>
In-Reply-To: <380404@nixpkgs.nixlore.dev>
References: <380404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380404/commits/f19d42e742147b3b38433cfc969c552d56ae5d24
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/maxima/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
index cf6f2f3bb25b..632bc9e4d1b3 100644
--- a/pkgs/applications/science/math/maxima/default.nix
+++ b/pkgs/applications/science/math/maxima/default.nix
@@ -58,9 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
       for prog in "$out/bin/"*; do
         wrapProgram "$prog" --prefix PATH ":" "$out/bin:${searchPath}"
       done
-      # Move emacs modules and documentation into the right place.
-      mkdir -p $out/share/emacs $out/share/doc
-      ln -s ../maxima/${finalAttrs.version}/emacs $out/share/emacs/site-lisp
+      # Move documentation into the right place.
+      mkdir -p $out/share/doc
       ln -s ../maxima/${finalAttrs.version}/doc $out/share/doc/maxima
     ''
     + (lib.optionalString (lisp-compiler.pname == "ecl") ''
