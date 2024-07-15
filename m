From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cedille: remove
Date: Mon, 15 Jul 2024 08:05:40 +0000
Message-ID: <327302.patch.b77036ad5a78@nixpkgs.nixlore.dev>
In-Reply-To: <327302@nixpkgs.nixlore.dev>
References: <327302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327302/commits/b77036ad5a787b5e619fbbdd41ad34a955c1c06f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages.nix  |  1 -
 .../manual-packages/cedille/default.nix       | 33 ----------
 ...ring.agda-to-compile-with-Agda-2.6.1.patch | 31 ----------
 .../science/logic/cedille/default.nix         | 60 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 --
 6 files changed, 1 insertion(+), 129 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/cedille/default.nix
 delete mode 100644 pkgs/applications/science/logic/cedille/Fix-to-string.agda-to-compile-with-Agda-2.6.1.patch
 delete mode 100644 pkgs/applications/science/logic/cedille/default.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 73e7f9a2c672..d9bfb6f8c6cc 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -112,7 +112,6 @@ in
   youtube-dl = callPackage ./manual-packages/youtube-dl { };
 
   # From old emacsPackages (pre emacsPackagesNg)
-  cedille = callPackage ./manual-packages/cedille { inherit (pkgs) cedille; };
   color-theme-solarized = callPackage ./manual-packages/color-theme-solarized { };
   hsc3-mode = callPackage ./manual-packages/hsc3 { };
   prolog-mode = callPackage ./manual-packages/prolog { };
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cedille/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cedille/default.nix
deleted file mode 100644
index e9a5e9128810..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cedille/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ stdenv
-, cedille
-, emacs
-}:
-
-stdenv.mkDerivation {
-  pname = "cedille-mode";
-
-  inherit (cedille) version src;
-
-  buildInputs = [ emacs ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -d $out/share/emacs/site-lisp
-    install se-mode/*.el se-mode/*.elc $out/share/emacs/site-lisp
-    install cedille-mode/*.el cedille-mode/*.elc $out/share/emacs/site-lisp
-    install *.el *.elc $out/share/emacs/site-lisp
-    substituteInPlace $out/share/emacs/site-lisp/cedille-mode.el \
-      --replace /usr/bin/cedille ${cedille}/bin/cedille
-
-    runHook postInstall
-  '';
-
-  meta = {
-    inherit (cedille.meta)
-      homepage license maintainers platforms;
-    description = "Emacs major mode for Cedille";
-  };
-}
diff --git a/pkgs/applications/science/logic/cedille/Fix-to-string.agda-to-compile-with-Agda-2.6.1.patch b/pkgs/applications/science/logic/cedille/Fix-to-string.agda-to-compile-with-Agda-2.6.1.patch
deleted file mode 100644
index 51f1478987eb..000000000000
--- a/pkgs/applications/science/logic/cedille/Fix-to-string.agda-to-compile-with-Agda-2.6.1.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From 563f023aba1034f4f433f412302b825b059ef5a5 Mon Sep 17 00:00:00 2001
-From: Mark Barbone <mark.l.barbone@gmail.com>
-Date: Sun, 19 Jul 2020 17:24:30 -0400
-Subject: [PATCH] Fix to-string.agda to compile with Agda 2.6.1
-
----
-Adapted from https://github.com/cedille/cedille/pull/156.
-
- src/to-string.agda | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/src/to-string.agda b/src/to-string.agda
-index 2505942..051a2da 100644
---- a/src/to-string.agda
-+++ b/src/to-string.agda
-@@ -100,9 +100,9 @@ no-parens {TK} _ _ _ = tt
- no-parens {QUALIF} _ _ _ = tt
- no-parens {ARG} _ _ _ = tt
- 
--pattern ced-ops-drop-spine = cedille-options.options.mk-options _ _ _ _ ff _ _ _ ff _
--pattern ced-ops-conv-arr = cedille-options.options.mk-options _ _ _ _ _ _ _ _ ff _
--pattern ced-ops-conv-abs = cedille-options.options.mk-options _ _ _ _ _ _ _ _ tt _
-+pattern ced-ops-drop-spine = cedille-options.mk-options _ _ _ _ ff _ _ _ ff _
-+pattern ced-ops-conv-arr = cedille-options.mk-options _ _ _ _ _ _ _ _ ff _
-+pattern ced-ops-conv-abs = cedille-options.mk-options _ _ _ _ _ _ _ _ tt _
- 
- drop-spine : cedille-options.options → {ed : exprd} → ctxt → ⟦ ed ⟧ → ⟦ ed ⟧
- drop-spine ops @ ced-ops-drop-spine = h
--- 
-2.27.0
-
diff --git a/pkgs/applications/science/logic/cedille/default.nix b/pkgs/applications/science/logic/cedille/default.nix
deleted file mode 100644
index 1ac3ff3fe310..000000000000
--- a/pkgs/applications/science/logic/cedille/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, alex
-, happy
-, Agda
-, buildPackages
-, ghcWithPackages
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.1.2";
-  pname = "cedille";
-
-  src = fetchFromGitHub {
-    owner = "cedille";
-    repo = "cedille";
-    rev = "v${version}";
-    sha256 = "1j745q9sd32fhcb96wjq6xvyqq1k6imppjnya6x0n99fyfnqzvg9";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    ./Fix-to-string.agda-to-compile-with-Agda-2.6.1.patch
-  ];
-
-  nativeBuildInputs = [ alex happy ];
-  buildInputs = [ Agda (ghcWithPackages (ps: [ps.ieee])) ];
-
-  LANG = "en_US.UTF-8";
-  LOCALE_ARCHIVE =
-    lib.optionalString (stdenv.buildPlatform.libc == "glibc")
-      "${buildPackages.glibcLocales}/lib/locale/locale-archive";
-
-  postPatch = ''
-    patchShebangs create-libraries.sh
-  '';
-
-  installPhase = ''
-    install -Dm755 -t $out/bin/ cedille
-    install -Dm755 -t $out/bin/ core/cedille-core
-    install -Dm644 -t $out/share/info docs/info/cedille-info-main.info
-
-    mkdir -p $out/lib/
-    cp -r lib/ $out/lib/cedille/
-  '';
-
-  meta = with lib; {
-    description = "Interactive theorem-prover and dependently typed programming language, based on extrinsic (aka Curry-style) type theory";
-    homepage = "https://cedille.github.io/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mpickering ];
-    platforms = platforms.unix;
-
-    # Broken due to Agda update.  See
-    # https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-881107449.
-    broken = true;
-    hydraPlatforms = platforms.none;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c531a2a06b4c..01408f24479a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -188,6 +188,7 @@ mapAliases ({
   cargo-graph = throw "cargo-graph has been removed as it is broken and archived upstream"; # Added 2024-03-16
   catfish = throw "'catfish' has been renamed to/replaced by 'xfce.catfish'"; # Converted to throw 2023-09-10
   cawbird = throw "cawbird has been abandoned upstream and is broken anyways due to Twitter closing its API";
+  cedille = throw "cedille has been removed from nixpkgs, as it was broken"; # Added 2024-07-15
   ccloud-cli = throw "ccloud-cli has been removed, please use confluent-cli instead"; # Added 2023-06-09
   certmgr-selfsigned = certmgr; # Added 2023-11-30
   chefdk = throw "chefdk has been removed due to being deprecated upstream by Chef Workstation"; # Added 2023-03-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9450e906fa82..92784b07e114 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4475,10 +4475,6 @@ with pkgs;
 
   cddl = callPackage ../development/tools/cddl { };
 
-  cedille = callPackage ../applications/science/logic/cedille
-                          { inherit (haskellPackages) alex happy Agda ghcWithPackages;
-                          };
-
   cel-go = callPackage ../development/interpreters/cel-go { };
 
   cfdyndns = callPackage ../applications/networking/dyndns/cfdyndns { };
