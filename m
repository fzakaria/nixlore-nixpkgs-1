From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [draft] auctex: remove
Date: Wed, 02 Oct 2024 23:13:07 +0000
Message-ID: <346026.patch.3c5dfbe409f1@nixpkgs.nixlore.dev>
In-Reply-To: <346026@nixpkgs.nixlore.dev>
References: <346026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346026/commits/3c5dfbe409f1cd37b680783e590c4a7eb97773a8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is superfluous, given that it is provided by nix elisp framework.
---
 .../elisp-packages/elpa-common-overrides.nix  |  4 +-
 pkgs/tools/typesetting/tex/auctex/default.nix | 41 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 3 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/tools/typesetting/tex/auctex/default.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
index fc77ac423b0e..a391b532ab17 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-common-overrides.nix
@@ -68,7 +68,9 @@ in
   # elisp error in old versions
   ampc = ignoreCompilationErrorIfOlder super.ampc "0.2.0.20240220.181558";
 
-  auctex = mkHome super.auctex;
+  auctex = (mkHome super.auctex).overrideAttrs (old: {
+    #
+  });
 
   auctex-cont-latexmk = mkHome super.auctex-cont-latexmk;
 
diff --git a/pkgs/tools/typesetting/tex/auctex/default.nix b/pkgs/tools/typesetting/tex/auctex/default.nix
deleted file mode 100644
index dc027b5c470e..000000000000
--- a/pkgs/tools/typesetting/tex/auctex/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib, stdenv, fetchurl, emacs, texliveBasic, ghostscript }:
-
-let auctex = stdenv.mkDerivation ( rec {
-  # Make this a valid tex(live-new) package;
-  # the pkgs attribute is provided with a hack below.
-  pname = "auctex";
-  version = "13.2";
-  tlType = "run";
-
-  outputs = [ "out" "tex" ];
-
-  src = fetchurl {
-    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-Hn5AKrz4RmlOuncZklvwlcI+8zpeZgIgHHS2ymCUQDU=";
-  };
-
-  buildInputs = [
-    emacs
-    ghostscript
-    (texliveBasic.withPackages (ps: [ ps.etoolbox ps.hypdoc ]))
-  ];
-
-  preConfigure = ''
-    mkdir -p "$tex"
-    export HOME=$(mktemp -d)
-  '';
-
-  configureFlags = [
-    "--with-lispdir=\${out}/share/emacs/site-lisp"
-    "--with-texmf-dir=\${tex}"
-  ];
-
-  meta = with lib; {
-    homepage = "https://www.gnu.org/software/auctex";
-    description = "Extensible package for writing and formatting TeX files in GNU Emacs and XEmacs";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-  };
-});
-
-in auctex // { pkgs = [ auctex.tex ]; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1f8067bb7ee..4bf081caff62 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4973,8 +4973,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  auctex = callPackage ../tools/typesetting/tex/auctex { };
-
   blahtexml = callPackage ../tools/typesetting/tex/blahtexml { };
 
   catdvi = callPackage ../tools/typesetting/tex/catdvi { };
