From: "Coutinho de Souza" <dev@onemoresuza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass: allow better support for extension overlays
Date: Tue, 21 May 2024 15:09:21 +0000
Message-ID: <313420.patch.da02d4d2cc77@nixpkgs.nixlore.dev>
In-Reply-To: <313420@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420/commits/da02d4d2cc77d895ca6399658297981cea66a6a8
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current implementation is cumbersome for extension overlays for the
reason that it passes the `passExtensions` attribute set to the user
function; thus, any addition to `pass.passthru.extensions` is ignored.

By adding the `extraExtensions` argument, we allow overlays to easily
add or override pass' extensions without the need of overriding the
`withExtensions` function.

Format with nixfmt-rfc-style.

Remove unneeded assertions.
---
 .../manual/release-notes/rl-2411.section.md   |   3 +
 pkgs/tools/security/pass/default.nix          | 217 +++++++++++-------
 2 files changed, 133 insertions(+), 87 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 7e1127ba6cb1..dbb43aed6351 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -241,6 +241,9 @@
   - Nemo is now built with gtk-layer-shell support, note that for now it will be expected to see nemo-desktop
     listed as a regular entry in Cinnamon Wayland session's window list applet.
 
+- `pass` has now the `extraExtensions` argument. With it, overlays may easily
+  add new extensions by just passing derivations to it, as its attributes.
+
 - Support for *runner registration tokens* has been [deprecated](https://gitlab.com/gitlab-org/gitlab/-/issues/380872)
   in `gitlab-runner` 15.6 and is expected to be removed in `gitlab-runner` 18.0. Configuration of existing runners
   should be changed to using *runner authentication tokens* by configuring
diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
index 735d025e2ea6..c6d23a2f1bb5 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -1,34 +1,54 @@
-{ stdenv, lib, pkgs, fetchurl, buildEnv
-, coreutils, findutils, gnugrep, gnused, getopt, git, tree, gnupg, openssl
-, which, openssh, procps, qrencode, makeWrapper, pass
-
-, xclip ? null, xdotool ? null, dmenu ? null
-, x11Support ? !stdenv.isDarwin , dmenuSupport ? (x11Support || waylandSupport)
-, waylandSupport ? false, wl-clipboard ? null
-, ydotool ? null, dmenu-wayland ? null
-
-# For backwards-compatibility
-, tombPluginSupport ? false
+{
+  stdenv,
+  lib,
+  pkgs,
+  fetchurl,
+  buildEnv,
+  coreutils,
+  findutils,
+  gnugrep,
+  gnused,
+  getopt,
+  git,
+  tree,
+  gnupg,
+  openssl,
+  which,
+  openssh,
+  procps,
+  qrencode,
+  makeWrapper,
+  pass,
+
+  xclip,
+  xdotool,
+  dmenu,
+  x11Support ? !stdenv.isDarwin,
+  dmenuSupport ? (x11Support || waylandSupport),
+  waylandSupport ? false,
+  wl-clipboard,
+  ydotool,
+  dmenu-wayland,
+
+  # For backwards-compatibility
+  tombPluginSupport ? false,
+
+  extraExtensions ? { },
 }:
 
-assert x11Support -> xclip != null;
-assert waylandSupport -> wl-clipboard != null;
-
 assert dmenuSupport -> x11Support || waylandSupport;
-assert dmenuSupport && x11Support
-  -> dmenu != null && xdotool != null;
-assert dmenuSupport && waylandSupport
-  -> dmenu-wayland != null && ydotool != null;
-
 
 let
-  passExtensions = import ./extensions { inherit pkgs; };
+  passExtensions = import ./extensions { inherit pkgs; } // extraExtensions;
 
-  env = extensions:
+  env =
+    extensions:
     let
-      selected = [ pass ] ++ extensions passExtensions
-        ++ lib.optional tombPluginSupport passExtensions.tomb;
-    in buildEnv {
+      selected = [
+        pass
+      ] ++ extensions passExtensions ++ lib.optional tombPluginSupport passExtensions.tomb;
+    in
+    buildEnv {
       name = "pass-env";
       paths = selected;
       nativeBuildInputs = [ makeWrapper ];
@@ -54,12 +74,12 @@ let
     };
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "1.7.4";
   pname = "password-store";
 
   src = fetchurl {
-    url    = "https://git.zx2c4.com/password-store/snapshot/${pname}-${version}.tar.xz";
+    url = "https://git.zx2c4.com/password-store/snapshot/password-store-${finalAttrs.version}.tar.xz";
     sha256 = "1h4k6w7g8pr169p5w9n6mkdhxl3pw51zphx7www6pvgjb7vgmafg";
   };
 
@@ -70,70 +90,87 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  installFlags = [ "PREFIX=$(out)" "WITH_ALLCOMP=yes" ];
+  installFlags = [
+    "PREFIX=$(out)"
+    "WITH_ALLCOMP=yes"
+  ];
 
   postInstall = lib.optionalString dmenuSupport ''
     cp "contrib/dmenu/passmenu" "$out/bin/"
   '';
 
-  wrapperPath = with lib; makeBinPath ([
-    coreutils
-    findutils
-    getopt
-    git
-    gnugrep
-    gnupg
-    gnused
-    tree
-    which
-    openssh
-    procps
-    qrencode
-  ] ++ optional stdenv.isDarwin openssl
-    ++ optional x11Support xclip
-    ++ optional waylandSupport wl-clipboard
-    ++ optionals (waylandSupport && dmenuSupport) [ ydotool dmenu-wayland ]
-    ++ optionals (x11Support && dmenuSupport) [ xdotool dmenu ]
-  );
-
-  postFixup = ''
-    # Fix program name in --help
-    substituteInPlace $out/bin/pass \
-      --replace 'PROGRAM="''${0##*/}"' "PROGRAM=pass"
-
-    # Ensure all dependencies are in PATH
-    wrapProgram $out/bin/pass \
-      --prefix PATH : "${wrapperPath}"
-  '' + lib.optionalString dmenuSupport ''
-    # We just wrap passmenu with the same PATH as pass. It doesn't
-    # need all the tools in there but it doesn't hurt either.
-    wrapProgram $out/bin/passmenu \
-      --prefix PATH : "$out/bin:${wrapperPath}"
-  '';
+  wrapperPath =
+    with lib;
+    makeBinPath (
+      [
+        coreutils
+        findutils
+        getopt
+        git
+        gnugrep
+        gnupg
+        gnused
+        tree
+        which
+        openssh
+        procps
+        qrencode
+      ]
+      ++ optional stdenv.isDarwin openssl
+      ++ optional x11Support xclip
+      ++ optional waylandSupport wl-clipboard
+      ++ optionals (waylandSupport && dmenuSupport) [
+        ydotool
+        dmenu-wayland
+      ]
+      ++ optionals (x11Support && dmenuSupport) [
+        xdotool
+        dmenu
+      ]
+    );
+
+  postFixup =
+    ''
+        # Fix program name in --help
+        substituteInPlace $out/bin/pass \
+          --replace 'PROGRAM="''${0##*/}"' "PROGRAM=pass"
+
+      # Ensure all dependencies are in PATH
+      wrapProgram $out/bin/pass \
+        --prefix PATH : "${finalAttrs.wrapperPath}"
+    ''
+    + lib.optionalString dmenuSupport ''
+      # We just wrap passmenu with the same PATH as pass. It doesn't
+      # need all the tools in there but it doesn't hurt either.
+      wrapProgram $out/bin/passmenu \
+        --prefix PATH : "$out/bin:${finalAttrs.wrapperPath}"
+    '';
 
   # Turn "check" into "installcheck", since we want to test our pass,
   # not the one before the fixup.
-  postPatch = ''
-    patchShebangs tests
-
-    substituteInPlace src/password-store.sh \
-      --replace "@out@" "$out"
-
-    # the turning
-    sed -i -e 's@^PASS=.*''$@PASS=$out/bin/pass@' \
-           -e 's@^GPGS=.*''$@GPG=${gnupg}/bin/gpg2@' \
-           -e '/which gpg/ d' \
-      tests/setup.sh
-  '' + lib.optionalString stdenv.isDarwin ''
-    # 'pass edit' uses hdid, which is not available from the sandbox.
-    rm -f tests/t0200-edit-tests.sh
-    rm -f tests/t0010-generate-tests.sh
-    rm -f tests/t0020-show-tests.sh
-    rm -f tests/t0050-mv-tests.sh
-    rm -f tests/t0100-insert-tests.sh
-    rm -f tests/t0300-reencryption.sh
-    rm -f tests/t0400-grep.sh
-  '';
+  postPatch =
+    ''
+      patchShebangs tests
+
+      substituteInPlace src/password-store.sh \
+        --replace "@out@" "$out"
+
+      # the turning
+      sed -i -e 's@^PASS=.*''$@PASS=$out/bin/pass@' \
+             -e 's@^GPGS=.*''$@GPG=${gnupg}/bin/gpg2@' \
+             -e '/which gpg/ d' \
+        tests/setup.sh
+    ''
+    + lib.optionalString stdenv.isDarwin ''
+      # 'pass edit' uses hdid, which is not available from the sandbox.
+      rm -f tests/t0200-edit-tests.sh
+      rm -f tests/t0010-generate-tests.sh
+      rm -f tests/t0020-show-tests.sh
+      rm -f tests/t0050-mv-tests.sh
+      rm -f tests/t0100-insert-tests.sh
+      rm -f tests/t0300-reencryption.sh
+      rm -f tests/t0400-grep.sh
+    '';
 
   doCheck = false;
 
@@ -148,11 +185,17 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Stores, retrieves, generates, and synchronizes passwords securely";
-    homepage    = "https://www.passwordstore.org/";
-    license     = licenses.gpl2Plus;
+    homepage = "https://www.passwordstore.org/";
+    license = licenses.gpl2Plus;
     mainProgram = "pass";
-    maintainers = with maintainers; [ lovek323 fpletz tadfisher globin ma27 ];
-    platforms   = platforms.unix;
+    maintainers = with maintainers; [
+      lovek323
+      fpletz
+      tadfisher
+      globin
+      ma27
+    ];
+    platforms = platforms.unix;
 
     longDescription = ''
       pass is a very simple password store that keeps passwords inside gpg2
@@ -162,4 +205,4 @@ stdenv.mkDerivation rec {
       synchronize, generate, and manipulate passwords.
     '';
   };
-}
+})
