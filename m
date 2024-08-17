From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emacsPackages.session-management-for-emacs: mkDerivation -> melpaBuild
Date: Sat, 17 Aug 2024 16:48:42 +0000
Message-ID: <335420.patch.42e92b1d77d6@nixpkgs.nixlore.dev>
In-Reply-To: <335420@nixpkgs.nixlore.dev>
References: <335420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335420/commits/42e92b1d77d6c0d28b8ac8bcf6b22f47ebb5dfc2
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../session-management-for-emacs/package.nix     | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
index 0238bb6127bd..ab2dfb7212c3 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
@@ -1,21 +1,15 @@
-{ stdenv, fetchurl, emacs, lib }:
+{ melpaBuild, fetchzip, lib }:
 
-stdenv.mkDerivation rec {
+melpaBuild rec {
   pname = "session-management-for-emacs";
+  ename = "session";
   version = "2.2a";
 
-  src = fetchurl {
+  src = fetchzip {
     url = "mirror://sourceforge/emacs-session/session-${version}.tar.gz";
-    sha256 = "37dfba7420b5164eab90dafa9e8bf9a2c8f76505fe2fefa14a64e81fa76d0144";
+    hash = "sha256-lc6NIX+lx97qCs5JqG7x0iVE6ki09Gy7DEQuPW2c+7s=";
   };
 
-  buildInputs = [ emacs ];
-
-  installPhase = ''
-    mkdir -p "$out/share/emacs/site-lisp"
-    cp lisp/*.el "$out/share/emacs/site-lisp/"
-  '';
-
   meta = with lib; {
     /* installation: add to your ~/.emacs
       (require 'session)
