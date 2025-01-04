From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Revert "treewide: format all inactive Nix files" for broot Commit d9d87c51960050e89c79e4025082ed965e770d68
Date: Sat, 04 Jan 2025 06:40:21 +0000
Message-ID: <370796.patch.a49dbd7e2676@nixpkgs.nixlore.dev>
In-Reply-To: <370796@nixpkgs.nixlore.dev>
References: <370796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370796/commits/a49dbd7e2676c0d0ac5c40fda9a46fc5e0e4614a
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/broot/default.nix | 99 ++++++++++++++-----------------
 1 file changed, 45 insertions(+), 54 deletions(-)

diff --git a/pkgs/tools/misc/broot/default.nix b/pkgs/tools/misc/broot/default.nix
index d05685bc1665..c162829b6ec9 100644
--- a/pkgs/tools/misc/broot/default.nix
+++ b/pkgs/tools/misc/broot/default.nix
@@ -1,21 +1,20 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  installShellFiles,
-  makeWrapper,
-  pkg-config,
-  libgit2,
-  oniguruma,
-  libiconv,
-  Foundation,
-  Security,
-  xorg,
-  zlib,
-  buildPackages,
-  withClipboard ? !stdenv.hostPlatform.isDarwin,
-  withTrash ? !stdenv.hostPlatform.isDarwin,
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, installShellFiles
+, makeWrapper
+, pkg-config
+, libgit2
+, oniguruma
+, libiconv
+, Foundation
+, Security
+, xorg
+, zlib
+, buildPackages
+, withClipboard ? !stdenv.hostPlatform.isDarwin
+, withTrash ? !stdenv.hostPlatform.isDarwin
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -37,18 +36,12 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs =
-    [
-      libgit2
-      oniguruma
-      xorg.libxcb
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Foundation
-      libiconv
-      Security
-      zlib
-    ];
+  buildInputs = [ libgit2 oniguruma xorg.libxcb ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    Foundation
+    libiconv
+    Security
+    zlib
+  ];
 
   buildFeatures = lib.optionals withTrash [ "trash" ] ++ lib.optionals withClipboard [ "clipboard" ];
 
@@ -61,36 +54,34 @@ rustPlatform.buildRustPackage rec {
       --replace "#version" "${version}"
   '';
 
-  postInstall =
-    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
-      # Install shell function for bash.
-      ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function bash > br.bash
-      install -Dm0444 -t $out/etc/profile.d br.bash
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    # Install shell function for bash.
+    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function bash > br.bash
+    install -Dm0444 -t $out/etc/profile.d br.bash
 
-      # Install shell function for zsh.
-      ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function zsh > br.zsh
-      install -Dm0444 br.zsh $out/share/zsh/site-functions/br
+    # Install shell function for zsh.
+    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function zsh > br.zsh
+    install -Dm0444 br.zsh $out/share/zsh/site-functions/br
 
-      # Install shell function for fish
-      ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function fish > br.fish
-      install -Dm0444 -t $out/share/fish/vendor_functions.d br.fish
+    # Install shell function for fish
+    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function fish > br.fish
+    install -Dm0444 -t $out/share/fish/vendor_functions.d br.fish
 
-    ''
-    + ''
-      # install shell completion files
-      OUT_DIR=$releaseDir/build/broot-*/out
+  '' + ''
+    # install shell completion files
+    OUT_DIR=$releaseDir/build/broot-*/out
 
-      installShellCompletion --bash $OUT_DIR/{br,broot}.bash
-      installShellCompletion --fish $OUT_DIR/{br,broot}.fish
-      installShellCompletion --zsh $OUT_DIR/{_br,_broot}
+    installShellCompletion --bash $OUT_DIR/{br,broot}.bash
+    installShellCompletion --fish $OUT_DIR/{br,broot}.fish
+    installShellCompletion --zsh $OUT_DIR/{_br,_broot}
 
-      installManPage man/broot.1
+    installManPage man/broot.1
 
-      # Do not nag users about installing shell integration, since
-      # it is impure.
-      wrapProgram $out/bin/broot \
-        --set BR_INSTALL no
-    '';
+    # Do not nag users about installing shell integration, since
+    # it is impure.
+    wrapProgram $out/bin/broot \
+      --set BR_INSTALL no
+  '';
 
   doInstallCheck = true;
   installCheckPhase = ''
