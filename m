From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] broot: format
Date: Sat, 04 Jan 2025 06:40:24 +0000
Message-ID: <370796.patch.3f77e1997600@nixpkgs.nixlore.dev>
In-Reply-To: <370796@nixpkgs.nixlore.dev>
References: <370796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370796/commits/3f77e1997600688e4a7f1aa983f550d1e496023f
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/broot/package.nix | 84 +++++++++++++++++--------------
 1 file changed, 46 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/br/broot/package.nix b/pkgs/by-name/br/broot/package.nix
index c1c705a7d40b..f42b934c6909 100644
--- a/pkgs/by-name/br/broot/package.nix
+++ b/pkgs/by-name/br/broot/package.nix
@@ -1,16 +1,17 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, installShellFiles
-, makeWrapper
-, pkg-config
-, libgit2
-, oniguruma
-, zlib
-, buildPackages
-, withClipboard ? true
-, withTrash ? !stdenv.hostPlatform.isDarwin
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  pkg-config,
+  libgit2,
+  oniguruma,
+  zlib,
+  buildPackages,
+  withClipboard ? true,
+  withTrash ? !stdenv.hostPlatform.isDarwin,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -33,9 +34,14 @@ rustPlatform.buildRustPackage rec {
   ];
 
   # TODO: once https://github.com/Canop/broot/issues/956 is released, oniguruma can be removed.
-  buildInputs = [ libgit2 oniguruma ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    zlib
-  ];
+  buildInputs =
+    [
+      libgit2
+      oniguruma
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      zlib
+    ];
 
   buildFeatures = lib.optionals withTrash [ "trash" ] ++ lib.optionals withClipboard [ "clipboard" ];
 
@@ -48,34 +54,36 @@ rustPlatform.buildRustPackage rec {
       --replace "#version" "${version}"
   '';
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
-    # Install shell function for bash.
-    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function bash > br.bash
-    install -Dm0444 -t $out/etc/profile.d br.bash
+  postInstall =
+    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+      # Install shell function for bash.
+      ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function bash > br.bash
+      install -Dm0444 -t $out/etc/profile.d br.bash
 
-    # Install shell function for zsh.
-    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function zsh > br.zsh
-    install -Dm0444 br.zsh $out/share/zsh/site-functions/br
+      # Install shell function for zsh.
+      ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function zsh > br.zsh
+      install -Dm0444 br.zsh $out/share/zsh/site-functions/br
 
-    # Install shell function for fish
-    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function fish > br.fish
-    install -Dm0444 -t $out/share/fish/vendor_functions.d br.fish
+      # Install shell function for fish
+      ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function fish > br.fish
+      install -Dm0444 -t $out/share/fish/vendor_functions.d br.fish
 
-  '' + ''
-    # install shell completion files
-    OUT_DIR=$releaseDir/build/broot-*/out
+    ''
+    + ''
+      # install shell completion files
+      OUT_DIR=$releaseDir/build/broot-*/out
 
-    installShellCompletion --bash $OUT_DIR/{br,broot}.bash
-    installShellCompletion --fish $OUT_DIR/{br,broot}.fish
-    installShellCompletion --zsh $OUT_DIR/{_br,_broot}
+      installShellCompletion --bash $OUT_DIR/{br,broot}.bash
+      installShellCompletion --fish $OUT_DIR/{br,broot}.fish
+      installShellCompletion --zsh $OUT_DIR/{_br,_broot}
 
-    installManPage man/broot.1
+      installManPage man/broot.1
 
-    # Do not nag users about installing shell integration, since
-    # it is impure.
-    wrapProgram $out/bin/broot \
-      --set BR_INSTALL no
-  '';
+      # Do not nag users about installing shell integration, since
+      # it is impure.
+      wrapProgram $out/bin/broot \
+        --set BR_INSTALL no
+    '';
 
   doInstallCheck = true;
   installCheckPhase = ''
