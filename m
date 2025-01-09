From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stumpwm: 22.11 -> 24.11
Date: Thu, 09 Jan 2025 19:45:17 +0000
Message-ID: <372466.patch.ecbc3c2a87d8@nixpkgs.nixlore.dev>
In-Reply-To: <372466@nixpkgs.nixlore.dev>
References: <372466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372466/commits/ecbc3c2a87d8f9850e4fd5f13469e6269be8bec4
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved outside lisp-modules to a separate package, so as to re-use its
Makefile-based build-system and make a step in the direction of leaving just
development libraries in lisp-modules.
---
 .../services/x11/window-managers/stumpwm.nix  |  5 ++-
 .../window-managers/stumpwm/default.nix       | 41 +++++++++++++++++
 pkgs/development/lisp-modules/packages.nix    | 44 +++----------------
 pkgs/top-level/all-packages.nix               |  9 +++-
 4 files changed, 57 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/applications/window-managers/stumpwm/default.nix

diff --git a/nixos/modules/services/x11/window-managers/stumpwm.nix b/nixos/modules/services/x11/window-managers/stumpwm.nix
index b97de030d7f6..8262d467c53b 100644
--- a/nixos/modules/services/x11/window-managers/stumpwm.nix
+++ b/nixos/modules/services/x11/window-managers/stumpwm.nix
@@ -14,16 +14,17 @@ in
 {
   options = {
     services.xserver.windowManager.stumpwm.enable = mkEnableOption "stumpwm";
+    services.xserver.windowManager.stumpwm.package = mkPackageOption pkgs "stumpwm" { };
   };
 
   config = mkIf cfg.enable {
     services.xserver.windowManager.session = singleton {
       name = "stumpwm";
       start = ''
-        ${pkgs.sbclPackages.stumpwm}/bin/stumpwm &
+        ${cfg.package}/bin/stumpwm &
         waitPID=$!
       '';
     };
-    environment.systemPackages = [ pkgs.sbclPackages.stumpwm ];
+    environment.systemPackages = [ cfg.package ];
   };
 }
diff --git a/pkgs/applications/window-managers/stumpwm/default.nix b/pkgs/applications/window-managers/stumpwm/default.nix
new file mode 100644
index 000000000000..be926cdc5a82
--- /dev/null
+++ b/pkgs/applications/window-managers/stumpwm/default.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  autoreconfHook,
+  sbcl,
+  texinfo,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "stumpwm";
+  version = "24.11";
+
+  src = fetchFromGitHub {
+    owner = "stumpwm";
+    repo = "stumpwm";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-Ba2HcAmNcZvnqU0jpLTxsBe8L+4aHbO/oM4Bp/IYEC0=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    sbcl
+    texinfo
+  ];
+
+  doCheck = true;
+
+  postConfigure = ''
+    export ASDF_OUTPUT_TRANSLATIONS=$(pwd):$(pwd)
+  '';
+
+  meta = {
+    description = "Tiling, keyboard driven window manager";
+    homepage = "https://stumpwm.github.io/";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "stumpwm";
+    maintainers = lib.teams.lisp.members;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 801fce5447cf..efb3e221fe05 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -190,45 +190,12 @@ let
     lispLibs = super.mathkit.lispLibs ++ [ super.sb-cga ];
   };
 
-  stumpwm = super.stumpwm.overrideLispAttrs (o: rec {
-    version = "22.11";
-    src = pkgs.fetchFromGitHub {
-      owner = "stumpwm";
-      repo = "stumpwm";
-      rev = version;
-      hash = "sha256-zXj17ucgyFhv7P0qEr4cYSVRPGrL1KEIofXWN2trr/M=";
+  stumpwm = super.stumpwm.overrideAttrs {
+    inherit (pkgs.stumpwm) src version;
+    meta = {
+      inherit (pkgs.stumpwm.meta) description license homepage;
     };
-    buildScript = pkgs.writeText "build-stumpwm.lisp" ''
-      (load "${super.stumpwm.asdfFasl}/asdf.${super.stumpwm.faslExt}")
-
-      (asdf:load-system 'stumpwm)
-
-      ;; Prevents package conflict error
-      (when (uiop:version<= "3.1.5" (asdf:asdf-version))
-        (uiop:symbol-call '#:asdf '#:register-immutable-system :stumpwm)
-        (dolist (system-name (uiop:symbol-call '#:asdf
-                                               '#:system-depends-on
-                                               (asdf:find-system :stumpwm)))
-          (uiop:symbol-call '#:asdf '#:register-immutable-system system-name)))
-
-      ;; Prevents "cannot create /homeless-shelter" error
-      (asdf:disable-output-translations)
-
-      (sb-ext:save-lisp-and-die
-        "stumpwm"
-        :executable t
-        :purify t
-        #+sb-core-compression :compression
-        #+sb-core-compression t
-        :toplevel #'stumpwm:stumpwm)
-    '';
-    installPhase = ''
-      mkdir -p $out/bin
-      cp -v stumpwm $out/bin
-    '';
-  });
-
-  stumpwm-unwrapped = super.stumpwm;
+  };
 
   clfswm = super.clfswm.overrideAttrs (o: rec {
     buildScript = pkgs.writeText "build-clfswm.lisp" ''
@@ -471,6 +438,7 @@ let
   } // optionalAttrs pkgs.config.allowAliases {
     cl-glib_dot_gio = throw "cl-glib_dot_gio was replaced by cl-gio";
     cl-gtk4_dot_webkit2 = throw "cl-gtk4_dot_webkit2 was replaced by cl-gtk4_dot_webkit";
+    stumpwm-unwrapped = throw "stumpwm-unwrapped is now just stumpwm";
   });
 
 in packages
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13c8356e50ce..40adafd50c32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15323,9 +15323,14 @@ with pkgs;
 
   inherit (ocaml-ng.ocamlPackages) stog;
 
-  stumpwm = sbclPackages.stumpwm;
+  stumpwm = callPackage ../applications/window-managers/stumpwm {
+    stdenv = stdenvNoCC;
+    sbcl = sbcl.withPackages (ps: with ps; [
+      alexandria cl-ppcre clx fiasco
+    ]);
+  };
 
-  stumpwm-unwrapped = sbclPackages.stumpwm-unwrapped;
+  stumpwm-unwrapped = sbclPackages.stumpwm;
 
   sublime3Packages = recurseIntoAttrs (callPackage ../applications/editors/sublime/3/packages.nix { });
 
