From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] heptagon: unpin ocaml 4.14
Date: Fri, 10 Jan 2025 22:02:22 +0000
Message-ID: <372762.patch.9f8ced3ab40e@nixpkgs.nixlore.dev>
In-Reply-To: <372762@nixpkgs.nixlore.dev>
References: <372762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372762/commits/9f8ced3ab40ec343d4fded68d7767179cb49bcc5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heptagon/package.nix          | 65 +++++++++++++++++++
 .../compilers/heptagon/default.nix            | 57 ----------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 65 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/he/heptagon/package.nix
 delete mode 100644 pkgs/development/compilers/heptagon/default.nix

diff --git a/pkgs/by-name/he/heptagon/package.nix b/pkgs/by-name/he/heptagon/package.nix
new file mode 100644
index 000000000000..be1b69a3a263
--- /dev/null
+++ b/pkgs/by-name/he/heptagon/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  makeWrapper,
+  ocamlPackages,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "heptagon";
+  version = "1.05.00";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.inria.fr";
+    owner = "synchrone";
+    repo = "heptagon";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-b4O48MQT3Neh8a1Z5wRgS701w6XrwpsbSMprlqTT+CE=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.inria.fr/synchrone/heptagon/-/commit/f10405e385ca25dc737727e0c210a44986929bf0.patch";
+      hash = "sha256-Sn55jEoRDYnEUg4SjuBDCNN4TNl2Dwn1fTjb9O8O1bo=";
+    })
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = with ocamlPackages; [
+    camlp4
+    findlib
+    makeWrapper
+    menhir
+    ocaml
+    ocamlbuild
+  ];
+
+  buildInputs = with ocamlPackages; [
+    camlp4
+    lablgtk
+    menhirLib
+    ocamlgraph
+  ];
+
+  # the heptagon library in lib/heptagon is not executable
+  postInstall = ''
+    find $out/lib/heptagon -type f -exec chmod -x {} \;
+  '';
+
+  postFixup = with ocamlPackages; ''
+    wrapProgram $out/bin/hepts \
+      --prefix CAML_LD_LIBRARY_PATH : "${lablgtk}/lib/ocaml/${ocaml.version}/site-lib/lablgtk2"
+  '';
+
+  meta = with lib; {
+    description = "Compiler for the Heptagon/BZR synchronous programming language";
+    homepage = "https://gitlab.inria.fr/synchrone/heptagon";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ wegank ];
+    mainProgram = "heptc";
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/compilers/heptagon/default.nix b/pkgs/development/compilers/heptagon/default.nix
deleted file mode 100644
index 0bfdb702aaaf..000000000000
--- a/pkgs/development/compilers/heptagon/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  makeWrapper,
-  ocamlPackages,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "heptagon";
-  version = "1.05.00";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.inria.fr";
-    owner = "synchrone";
-    repo = "heptagon";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-b4O48MQT3Neh8a1Z5wRgS701w6XrwpsbSMprlqTT+CE=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = with ocamlPackages; [
-    camlp4
-    findlib
-    makeWrapper
-    menhir
-    ocaml
-    ocamlbuild
-  ];
-
-  buildInputs = with ocamlPackages; [
-    camlp4
-    lablgtk
-    menhirLib
-    ocamlgraph
-  ];
-
-  # the heptagon library in lib/heptagon is not executable
-  postInstall = ''
-    find $out/lib/heptagon -type f -exec chmod -x {} \;
-  '';
-
-  postFixup = with ocamlPackages; ''
-    wrapProgram $out/bin/hepts \
-      --prefix CAML_LD_LIBRARY_PATH : "${lablgtk}/lib/ocaml/${ocaml.version}/site-lib/lablgtk2"
-  '';
-
-  meta = with lib; {
-    description = "Compiler for the Heptagon/BZR synchronous programming language";
-    homepage = "https://gitlab.inria.fr/synchrone/heptagon";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ wegank ];
-    mainProgram = "heptc";
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd1a3db79f56..57a4c19227c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6358,10 +6358,6 @@ with pkgs;
     inherit (emacs.pkgs.melpaStablePackages) irony;
   };
 
-  heptagon = callPackage ../development/compilers/heptagon {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   openjfx17 = openjfx;
   openjfx21 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "21"; };
   openjfx23 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "23"; };
