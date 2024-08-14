From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacsPackages.notdeft: make the native binary overridable
Date: Wed, 14 Aug 2024 16:53:33 +0000
Message-ID: <334663.patch.6d0653579f7c@nixpkgs.nixlore.dev>
In-Reply-To: <334663@nixpkgs.nixlore.dev>
References: <334663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334663/commits/6d0653579f7c31c91e473761aa1d86ee02a14687
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, users cannot override the source of the native
binary notdeft-xapian.  This patch fixes that issue by rewriting
notdeft as a single derivation.
---
 .../manual-packages/notdeft/package.nix       | 57 +++++++------------
 1 file changed, 19 insertions(+), 38 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
index 324db6dede1f..f1772ac0a404 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
@@ -16,7 +16,7 @@
   withIvy ? false,
 }:
 
-let
+melpaBuild {
   pname = "notdeft";
   version = "0-unstable-2021-12-04";
 
@@ -27,47 +27,12 @@ let
     hash = "sha256-LMMLJFVpmoE/y3MqrgY2fmsehmzk6TkLsVoHmFUxiSw=";
   };
 
-  # Xapian bindings for NotDeft
-  notdeft-xapian = stdenv.mkDerivation {
-    pname = "notdeft-xapian";
-    inherit version src;
-
-    strictDeps = true;
-
-    nativeBuildInputs = [ pkg-config ];
-
-    buildInputs = [
-      tclap
-      xapian
-    ];
-
-    buildPhase = ''
-      runHook preBuild
-
-      $CXX -std=c++11 -o notdeft-xapian xapian/notdeft-xapian.cc -lxapian
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/bin
-      cp notdeft-xapian $out/bin
-
-      runHook postInstall
-    '';
-  };
-in
-melpaBuild {
-  inherit pname version src;
-
   packageRequires = lib.optional withHydra hydra ++ lib.optional withIvy ivy;
 
   postPatch = ''
     substituteInPlace notdeft-xapian.el \
       --replace 'defcustom notdeft-xapian-program nil' \
-                "defcustom notdeft-xapian-program \"${notdeft-xapian}/bin/notdeft-xapian\""
+                "defcustom notdeft-xapian-program \"$out/bin/notdeft-xapian\""
   '';
 
   files = ''
@@ -77,8 +42,24 @@ melpaBuild {
      ${lib.optionalString withIvy ''"extras/notdeft-ivy.el"''})
   '';
 
+  strictDeps = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    tclap
+    xapian
+  ];
+
+  preBuild = ''
+    $CXX -std=c++11 -o notdeft-xapian xapian/notdeft-xapian.cc -lxapian
+  '';
+
+  preInstall = ''
+    install -D --target-directory=$out/bin source/notdeft-xapian
+  '';
+
   passthru = {
-    inherit notdeft-xapian;
     updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
   };
 
