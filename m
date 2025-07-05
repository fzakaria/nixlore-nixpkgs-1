From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] treewide: remove usage of emulator for shell completions
Date: Sat, 05 Jul 2025 13:51:20 +0000
Message-ID: <422712.patch.6b13147d0072@nixpkgs.nixlore.dev>
In-Reply-To: <422712@nixpkgs.nixlore.dev>
References: <422712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422712/commits/6b13147d0072227b99458253267974d9de403bef
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ba/bacon/package.nix             | 14 +++---
 pkgs/by-name/br/broot/package.nix             | 17 ++++---
 pkgs/by-name/fo/foxglove-cli/package.nix      | 17 ++++---
 pkgs/by-name/gh/gh-classroom/package.nix      | 17 ++++---
 pkgs/by-name/gi/git-gr/package.nix            | 32 +++++++------
 pkgs/by-name/gi/git-prole/package.nix         | 34 ++++++++------
 pkgs/by-name/gi/gitoxide/package.nix          | 15 +++++--
 pkgs/by-name/gu/guesswidth/package.nix        | 17 ++++---
 pkgs/by-name/ju/jujutsu/package.nix           |  8 +++-
 pkgs/by-name/ku/kubectl-rook-ceph/package.nix | 28 ++++++------
 pkgs/by-name/mc/mcap-cli/package.nix          | 18 +++++---
 pkgs/by-name/md/mdtsql/package.nix            | 17 ++++---
 pkgs/by-name/mo/moon/package.nix              | 17 ++++---
 pkgs/by-name/mr/mrpack-install/package.nix    | 14 +++---
 pkgs/by-name/ne/nelm/package.nix              | 13 +++---
 pkgs/by-name/nh/nh/package.nix                | 13 +++---
 pkgs/by-name/pi/pixi/package.nix              | 17 ++++---
 pkgs/by-name/po/podman-bootc/package.nix      | 14 +++---
 pkgs/by-name/ra/rattler-build/package.nix     | 17 ++++---
 pkgs/by-name/ri/ripgrep/package.nix           | 23 +++++-----
 pkgs/by-name/ru/ruff/package.nix              | 17 ++++---
 pkgs/by-name/si/siketyan-ghr/package.nix      | 12 +++--
 pkgs/by-name/st/starship/package.nix          | 24 +++++-----
 pkgs/by-name/st/strip-ansi/package.nix        |  9 ++--
 pkgs/by-name/ti/tinymist/package.nix          | 17 ++++---
 pkgs/by-name/ty/ty/package.nix                | 17 ++++---
 pkgs/by-name/uv/uv/package.nix                | 17 ++++---
 pkgs/by-name/vr/vrc-get/package.nix           | 16 ++++---
 pkgs/by-name/xl/xlsxsql/package.nix           | 17 ++++---
 pkgs/by-name/xo/xo/package.nix                | 17 ++++---
 pkgs/by-name/ya/yandex-cloud/package.nix      | 45 +++++++++----------
 pkgs/by-name/yg/ygot/package.nix              | 22 ++++-----
 .../development/tools/rust/rustup/default.nix | 34 +++++++-------
 33 files changed, 360 insertions(+), 266 deletions(-)

diff --git a/pkgs/by-name/ba/bacon/package.nix b/pkgs/by-name/ba/bacon/package.nix
index c24dd3b81c86..21366afd3a41 100644
--- a/pkgs/by-name/ba/bacon/package.nix
+++ b/pkgs/by-name/ba/bacon/package.nix
@@ -59,13 +59,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall =
     let
-      bacon = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/bacon";
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/bacon"
+        else
+          lib.getExe buildPackages.bacon;
     in
-    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    ''
       installShellCompletion --cmd bacon \
-        --bash <(COMPLETE=bash ${bacon}) \
-        --fish <(COMPLETE=fish ${bacon}) \
-        --zsh <(COMPLETE=zsh ${bacon})
+        --bash <(COMPLETE=bash ${exe}) \
+        --fish <(COMPLETE=fish ${exe}) \
+        --zsh <(COMPLETE=zsh ${exe})
     '';
 
   passthru = {
diff --git a/pkgs/by-name/br/broot/package.nix b/pkgs/by-name/br/broot/package.nix
index 82a961dae3c6..94d9de090936 100644
--- a/pkgs/by-name/br/broot/package.nix
+++ b/pkgs/by-name/br/broot/package.nix
@@ -54,21 +54,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postInstall =
-    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/broot"
+        else
+          lib.getExe buildPackages.broot;
+    in
+    ''
       # Install shell function for bash.
-      ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function bash > br.bash
+      ${exe} --print-shell-function bash > br.bash
       install -Dm0444 -t $out/etc/profile.d br.bash
 
       # Install shell function for zsh.
-      ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function zsh > br.zsh
+      ${exe} --print-shell-function zsh > br.zsh
       install -Dm0444 br.zsh $out/share/zsh/site-functions/br
 
       # Install shell function for fish
-      ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function fish > br.fish
+      ${exe} --print-shell-function fish > br.fish
       install -Dm0444 -t $out/share/fish/vendor_functions.d br.fish
 
-    ''
-    + ''
       # install shell completion files
       OUT_DIR=$releaseDir/build/broot-*/out
 
diff --git a/pkgs/by-name/fo/foxglove-cli/package.nix b/pkgs/by-name/fo/foxglove-cli/package.nix
index a177bd518359..c0e441fe4cdd 100644
--- a/pkgs/by-name/fo/foxglove-cli/package.nix
+++ b/pkgs/by-name/fo/foxglove-cli/package.nix
@@ -50,17 +50,20 @@ buildGoModule (finalAttrs: {
     in
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/foxglove"
+        else
+          lib.getExe buildPackages.foxglove-cli;
     in
     ''
       installShellCompletion --cmd foxglove \
-        --bash <(${emulator} $out/bin/foxglove completion bash) \
-        --fish <(${emulator} $out/bin/foxglove completion fish) \
-        --zsh <(${emulator} $out/bin/foxglove completion zsh)
-    ''
-  );
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    '';
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/gh/gh-classroom/package.nix b/pkgs/by-name/gh/gh-classroom/package.nix
index 910e31d7f12f..84769641c7bc 100644
--- a/pkgs/by-name/gh/gh-classroom/package.nix
+++ b/pkgs/by-name/gh/gh-classroom/package.nix
@@ -28,17 +28,20 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/gh-classroom"
+        else
+          lib.getExe buildPackages.gh-classroom;
     in
     ''
       installShellCompletion --cmd gh-classroom \
-        --bash <(${emulator} $out/bin/gh-classroom --bash-completion) \
-        --fish <(${emulator} $out/bin/gh-classroom --fish-completion) \
-        --zsh <(${emulator} $out/bin/gh-classroom --zsh-completion)
-    ''
-  );
+        --bash <(${exe} --bash-completion) \
+        --fish <(${exe} --fish-completion) \
+        --zsh <(${exe} --zsh-completion)
+    '';
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/gi/git-gr/package.nix b/pkgs/by-name/gi/git-gr/package.nix
index d7e82c61246f..1420bad40f61 100644
--- a/pkgs/by-name/gi/git-gr/package.nix
+++ b/pkgs/by-name/gi/git-gr/package.nix
@@ -11,8 +11,6 @@
   openssl,
 }:
 let
-  canRunGitGr = stdenv.hostPlatform.emulatorAvailable buildPackages;
-  gitGr = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/git-gr";
   pname = "git-gr";
   version = "1.4.3";
 in
@@ -41,18 +39,26 @@ rustPlatform.buildRustPackage {
       libiconv
     ];
 
-  postInstall = lib.optionalString canRunGitGr ''
-    manpages=$(mktemp -d)
-    ${gitGr} manpages "$manpages"
-    for manpage in "$manpages"/*; do
-      installManPage "$manpage"
-    done
+  postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/git-gr"
+        else
+          lib.getExe buildPackages.git-gr;
+    in
+    ''
+      manpages=$(mktemp -d)
+      ${exe} manpages "$manpages"
+      for manpage in "$manpages"/*; do
+        installManPage "$manpage"
+      done
 
-    installShellCompletion --cmd git-gr \
-      --bash <(${gitGr} completions bash) \
-      --fish <(${gitGr} completions fish) \
-      --zsh <(${gitGr} completions zsh)
-  '';
+      installShellCompletion --cmd git-gr \
+        --bash <(${exe} completions bash) \
+        --fish <(${exe} completions fish) \
+        --zsh <(${exe} completions zsh)
+    '';
 
   meta = {
     homepage = "https://github.com/9999years/git-gr";
diff --git a/pkgs/by-name/gi/git-prole/package.nix b/pkgs/by-name/gi/git-prole/package.nix
index ce67f6958484..2ee387560ec9 100644
--- a/pkgs/by-name/gi/git-prole/package.nix
+++ b/pkgs/by-name/gi/git-prole/package.nix
@@ -9,8 +9,6 @@
   installShellFiles,
 }:
 let
-  emulatorAvailable = stdenv.hostPlatform.emulatorAvailable buildPackages;
-  emulator = stdenv.hostPlatform.emulator buildPackages;
   version = "0.5.3";
 in
 rustPlatform.buildRustPackage {
@@ -37,18 +35,26 @@ rustPlatform.buildRustPackage {
     installShellFiles
   ];
 
-  postInstall = lib.optionalString emulatorAvailable ''
-    manpages=$(mktemp -d)
-    ${emulator} $out/bin/git-prole manpages "$manpages"
-    for manpage in "$manpages"/*; do
-      installManPage "$manpage"
-    done
-
-    installShellCompletion --cmd git-prole \
-      --bash <(${emulator} $out/bin/git-prole completions bash) \
-      --fish <(${emulator} $out/bin/git-prole completions fish) \
-      --zsh <(${emulator} $out/bin/git-prole completions zsh)
-  '';
+  postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/git-prole"
+        else
+          lib.getExe buildPackages.git-prole;
+    in
+    ''
+      manpages=$(mktemp -d)
+      ${exe} manpages "$manpages"
+      for manpage in "$manpages"/*; do
+        installManPage "$manpage"
+      done
+
+      installShellCompletion --cmd git-prole \
+        --bash <(${exe} completions bash) \
+        --fish <(${exe} completions fish) \
+        --zsh <(${exe} completions zsh)
+    '';
 
   meta = {
     homepage = "https://github.com/9999years/git-prole";
diff --git a/pkgs/by-name/gi/gitoxide/package.nix b/pkgs/by-name/gi/gitoxide/package.nix
index 39dbd6e46488..d12f43b6c752 100644
--- a/pkgs/by-name/gi/gitoxide/package.nix
+++ b/pkgs/by-name/gi/gitoxide/package.nix
@@ -12,9 +12,16 @@
 }:
 
 let
-  canRunCmd = stdenv.hostPlatform.emulatorAvailable buildPackages;
-  gix = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/gix";
-  ein = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/ein";
+  gix =
+    if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+      "$out/bin/gix"
+    else
+      lib.getExe' buildPackages.gitoxide "gix";
+  ein =
+    if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+      "$out/bin/ein"
+    else
+      lib.getExe' buildPackages.gitoxide "ein";
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gitoxide";
@@ -38,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ curl ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ];
 
-  preFixup = lib.optionalString canRunCmd ''
+  preFixup = ''
     installShellCompletion --cmd gix \
       --bash <(${gix} completions --shell bash) \
       --fish <(${gix} completions --shell fish) \
diff --git a/pkgs/by-name/gu/guesswidth/package.nix b/pkgs/by-name/gu/guesswidth/package.nix
index 92ad7241f369..948e3e5c42b3 100644
--- a/pkgs/by-name/gu/guesswidth/package.nix
+++ b/pkgs/by-name/gu/guesswidth/package.nix
@@ -30,17 +30,20 @@ buildGoModule rec {
     installShellFiles
   ];
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/guesswidth"
+        else
+          lib.getExe buildPackages.guesswidth;
     in
     ''
       installShellCompletion --cmd guesswidth \
-        --bash <(${emulator} $out/bin/guesswidth completion bash) \
-        --fish <(${emulator} $out/bin/guesswidth completion fish) \
-        --zsh <(${emulator} $out/bin/guesswidth completion zsh)
-    ''
-  );
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    '';
 
   nativeInstallCheckInputs = [
     versionCheckHook
diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 2d3302a080cb..0224eba11c8f 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -68,9 +68,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall =
     let
-      jj = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/jj";
+      jj =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/jj"
+        else
+          lib.getExe buildPackages.jujutsu;
     in
-    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    ''
       mkdir -p $out/share/man
       ${jj} util install-man-pages $out/share/man/
 
diff --git a/pkgs/by-name/ku/kubectl-rook-ceph/package.nix b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
index 57c4de68d68b..602bcb03d484 100644
--- a/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
+++ b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
@@ -21,23 +21,23 @@ buildGoModule (finalAttrs: {
   postInstall = ''
     mv $out/bin/cmd $out/bin/kubectl-rook-ceph
   '';
+
   # FIXME: uncomment once https://github.com/rook/kubectl-rook-ceph/issues/353 has been resolved
   # nativeBuildInputs = [ installShellFiles ];
   # postInstall =
-  #   ''
-  #     ln -s $out/bin/cmd $out/bin/kubectl-rook-ceph
-  #   ''
-  #   + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
-  #     let
-  #       emulator = stdenv.hostPlatform.emulator buildPackages;
-  #     in
-  #     ''
-  #       installShellCompletion --cmd kubectl-rook-ceph \
-  #       --bash <(${emulator} $out/bin/kubectl-rook-ceph completion bash) \
-  #       --fish <(${emulator} $out/bin/kubectl-rook-ceph completion fish) \
-  #       --zsh <(${emulator} $out/bin/kubectl-rook-ceph completion zsh)
-  #     ''
-  #   );
+  #   let
+  #    exe =
+  #      if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+  #        "$out/bin/kubectl-rook-ceph"
+  #      else
+  #        lib.getExe buildPackages.kubectl-rook-ceph;
+  #  in
+  #  ''
+  #    installShellCompletion --cmd kubectl-rook-ceph \
+  #    --bash <(${exe} completion bash) \
+  #    --fish <(${exe} completion fish) \
+  #    --zsh <(${exe} completion zsh)
+  #  '';
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/mc/mcap-cli/package.nix b/pkgs/by-name/mc/mcap-cli/package.nix
index 855caa82deda..641e23bb7640 100644
--- a/pkgs/by-name/mc/mcap-cli/package.nix
+++ b/pkgs/by-name/mc/mcap-cli/package.nix
@@ -46,17 +46,21 @@ buildGoModule {
     "-skip=TestCat|TestInfo"
   ];
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/mcap"
+        else
+          lib.getExe buildPackages.mcap-cli;
     in
     ''
       installShellCompletion --cmd mcap \
-        --bash <(${emulator} $out/bin/mcap completion bash) \
-        --fish <(${emulator} $out/bin/mcap completion fish) \
-        --zsh <(${emulator} $out/bin/mcap completion zsh)
-    ''
-  );
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
diff --git a/pkgs/by-name/md/mdtsql/package.nix b/pkgs/by-name/md/mdtsql/package.nix
index 69c3935d2934..2e04a7b6f1ed 100644
--- a/pkgs/by-name/md/mdtsql/package.nix
+++ b/pkgs/by-name/md/mdtsql/package.nix
@@ -24,17 +24,20 @@ buildGoModule rec {
     installShellFiles
   ];
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/mdtsql"
+        else
+          lib.getExe buildPackages.mdtsql;
     in
     ''
       installShellCompletion --cmd mdtsql \
-        --bash <(${emulator} $out/bin/mdtsql completion bash) \
-        --fish <(${emulator} $out/bin/mdtsql completion fish) \
-        --zsh <(${emulator} $out/bin/mdtsql completion zsh)
-    ''
-  );
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    '';
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index 59736215c51b..a66b5b0078d8 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -35,17 +35,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
   ];
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/moon"
+        else
+          lib.getExe buildPackages.moon;
     in
     ''
       installShellCompletion --cmd moon \
-        --bash <(${emulator} $out/bin/moon completions --shell bash) \
-        --fish <(${emulator} $out/bin/moon completions --shell fish) \
-        --zsh <(${emulator} $out/bin/moon completions --shell zsh)
-    ''
-  );
+        --bash <(${exe} completions --shell bash) \
+        --fish <(${exe} completions --shell fish) \
+        --zsh <(${exe} completions --shell zsh)
+    '';
 
   # Some tests fail, because test using internet connection and install NodeJS by example
   doCheck = false;
diff --git a/pkgs/by-name/mr/mrpack-install/package.nix b/pkgs/by-name/mr/mrpack-install/package.nix
index aa232e169d9b..0ef2022b3a8f 100644
--- a/pkgs/by-name/mr/mrpack-install/package.nix
+++ b/pkgs/by-name/mr/mrpack-install/package.nix
@@ -61,13 +61,17 @@ buildGoModule {
 
   postInstall =
     let
-      mrpack-install = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/mrpack-install";
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/mrpack-install"
+        else
+          lib.getExe buildPackages.mrpack-install;
     in
-    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    ''
       installShellCompletion --cmd mrpack-install \
-        --bash <(${mrpack-install} completion bash) \
-        --fish <(${mrpack-install} completion fish) \
-        --zsh <(${mrpack-install} completion zsh)
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
     '';
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/ne/nelm/package.nix b/pkgs/by-name/ne/nelm/package.nix
index 38af6902694b..4c299e8d2c4a 100644
--- a/pkgs/by-name/ne/nelm/package.nix
+++ b/pkgs/by-name/ne/nelm/package.nix
@@ -36,18 +36,21 @@ buildGoModule (finalAttrs: {
     unset subPackages
   '';
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/nelm"
+        else
+          lib.getExe buildPackages.nelm;
     in
     ''
       for shell in bash fish zsh; do
         installShellCompletion \
           --cmd nelm \
-          --$shell <(${emulator} $out/bin/nelm completion $shell)
+          --$shell <(${exe} completion $shell)
       done
-    ''
-  );
+    '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index e2039517580b..4ea97359efa7 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -34,20 +34,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeBinaryWrapper
   ];
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/nh"
+        else
+          lib.getExe buildPackages.nh;
     in
     ''
       mkdir completions
 
       for shell in bash zsh fish; do
-        NH_NO_CHECKS=1 ${emulator} $out/bin/nh completions $shell > completions/nh.$shell
+        NH_NO_CHECKS=1 ${exe} completions $shell > completions/nh.$shell
       done
 
       installShellCompletion completions/*
-    ''
-  );
+    '';
 
   postFixup = ''
     wrapProgram $out/bin/nh \
diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index 591ae99258eb..40b72e6b1712 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -44,17 +44,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # As the version is updated, the number of failed tests continues to grow.
   doCheck = false;
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/pixi"
+        else
+          lib.getExe buildPackages.pixi;
     in
     ''
       installShellCompletion --cmd pixi \
-        --bash <(${emulator} $out/bin/pixi completion --shell bash) \
-        --fish <(${emulator} $out/bin/pixi completion --shell fish) \
-        --zsh <(${emulator} $out/bin/pixi completion --shell zsh)
-    ''
-  );
+        --bash <(${exe} completion --shell bash) \
+        --fish <(${exe} completion --shell fish) \
+        --zsh <(${exe} completion --shell zsh)
+    '';
 
   nativeInstallCheckInputs = [
     versionCheckHook
diff --git a/pkgs/by-name/po/podman-bootc/package.nix b/pkgs/by-name/po/podman-bootc/package.nix
index 0c4b67ef6280..5247d798b406 100644
--- a/pkgs/by-name/po/podman-bootc/package.nix
+++ b/pkgs/by-name/po/podman-bootc/package.nix
@@ -47,17 +47,21 @@ buildGoModule rec {
 
   postInstall =
     let
-      podman-bootc = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/podman-bootc";
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/podman-bootc"
+        else
+          lib.getExe buildPackages.podman-bootc;
     in
-    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    ''
       # podman-bootc always tries to touch cache and run dirs, no matter the command
       export HOME=$TMPDIR
       export XDG_RUNTIME_DIR=$TMPDIR
 
       installShellCompletion --cmd podman-bootc \
-        --bash <(${podman-bootc} completion bash) \
-        --fish <(${podman-bootc} completion fish) \
-        --zsh <(${podman-bootc} completion zsh)
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
     '';
 
   meta = {
diff --git a/pkgs/by-name/ra/rattler-build/package.nix b/pkgs/by-name/ra/rattler-build/package.nix
index 59f9acb6c46e..07f2db0d92b9 100644
--- a/pkgs/by-name/ra/rattler-build/package.nix
+++ b/pkgs/by-name/ra/rattler-build/package.nix
@@ -39,17 +39,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "--bin rattler-build" ]; # other bin like `generate-cli-docs` shouldn't be distributed.
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/rattler-build"
+        else
+          lib.getExe buildPackages.rattler-build;
     in
     ''
       installShellCompletion --cmd rattler-build \
-        --bash <(${emulator} $out/bin/rattler-build completion --shell bash) \
-        --fish <(${emulator} $out/bin/rattler-build completion --shell fish) \
-        --zsh <(${emulator} $out/bin/rattler-build completion --shell zsh)
-    ''
-  );
+        --bash <(${exe} completion --shell bash) \
+        --fish <(${exe} completion --shell fish) \
+        --zsh <(${exe} completion --shell zsh)
+    '';
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [
diff --git a/pkgs/by-name/ri/ripgrep/package.nix b/pkgs/by-name/ri/ripgrep/package.nix
index 12418a4e34fc..4070c3b37764 100644
--- a/pkgs/by-name/ri/ripgrep/package.nix
+++ b/pkgs/by-name/ri/ripgrep/package.nix
@@ -12,8 +12,11 @@
 }:
 
 let
-  canRunRg = stdenv.hostPlatform.emulatorAvailable buildPackages;
-  rg = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/rg${stdenv.hostPlatform.extensions.executable}";
+  exe =
+    if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+      "$out/bin/rg${stdenv.hostPlatform.extensions.executable}"
+    else
+      lib.getExe buildPackages.ripgrep;
 in
 rustPlatform.buildRustPackage rec {
   pname = "ripgrep";
@@ -37,14 +40,14 @@ rustPlatform.buildRustPackage rec {
 
   buildFeatures = lib.optional withPCRE2 "pcre2";
 
-  postFixup = lib.optionalString canRunRg ''
-    ${rg} --generate man > rg.1
+  postFixup = ''
+    ${exe} --generate man > rg.1
     installManPage rg.1
 
     installShellCompletion --cmd rg \
-      --bash <(${rg} --generate complete-bash) \
-      --fish <(${rg} --generate complete-fish) \
-      --zsh <(${rg} --generate complete-zsh)
+      --bash <(${exe} --generate complete-bash) \
+      --fish <(${exe} --generate complete-fish) \
+      --zsh <(${exe} --generate complete-zsh)
   '';
 
   doInstallCheck = true;
@@ -52,11 +55,11 @@ rustPlatform.buildRustPackage rec {
     ''
       file="$(mktemp)"
       echo "abc\nbcd\ncde" > "$file"
-      ${rg} -N 'bcd' "$file"
-      ${rg} -N 'cd' "$file"
+      ${exe} -N 'bcd' "$file"
+      ${exe} -N 'cd' "$file"
     ''
     + lib.optionalString withPCRE2 ''
-      echo '(a(aa)aa)' | ${rg} -P '\((a*|(?R))*\)'
+      echo '(a(aa)aa)' | ${exe} -P '\((a*|(?R))*\)'
     '';
 
   meta = {
diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
index 82ea5524164a..20d63ab77c3b 100644
--- a/pkgs/by-name/ru/ruff/package.nix
+++ b/pkgs/by-name/ru/ruff/package.nix
@@ -36,17 +36,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rust-jemalloc-sys
   ];
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/ruff"
+        else
+          lib.getExe buildPackages.ruff;
     in
     ''
       installShellCompletion --cmd ruff \
-        --bash <(${emulator} $out/bin/ruff generate-shell-completion bash) \
-        --fish <(${emulator} $out/bin/ruff generate-shell-completion fish) \
-        --zsh <(${emulator} $out/bin/ruff generate-shell-completion zsh)
-    ''
-  );
+        --bash <(${exe} generate-shell-completion bash) \
+        --fish <(${exe} generate-shell-completion fish) \
+        --zsh <(${exe} generate-shell-completion zsh)
+    '';
 
   # Run cargo tests
   checkType = "debug";
diff --git a/pkgs/by-name/si/siketyan-ghr/package.nix b/pkgs/by-name/si/siketyan-ghr/package.nix
index 7293bbf2f33a..36c49417d1bd 100644
--- a/pkgs/by-name/si/siketyan-ghr/package.nix
+++ b/pkgs/by-name/si/siketyan-ghr/package.nix
@@ -40,12 +40,16 @@ rustPlatform.buildRustPackage rec {
 
   postInstall =
     let
-      ghr = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/ghr";
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/ghr"
+        else
+          lib.getExe buildPackages.siketyan-ghr;
     in
-    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    ''
       installShellCompletion --cmd ghr \
-        --bash <(${ghr} shell --completion bash) \
-        --fish <(${ghr} shell --completion fish)
+        --bash <(${exe} shell --completion bash) \
+        --fish <(${exe} shell --completion fish)
     '';
 
   env = {
diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
index 404816b79a83..e125b710db49 100644
--- a/pkgs/by-name/st/starship/package.nix
+++ b/pkgs/by-name/st/starship/package.nix
@@ -28,22 +28,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/starship"
+        else
+          lib.getExe buildPackages.starship;
+    in
     ''
       presetdir=$out/share/starship/presets/
       mkdir -p $presetdir
       cp docs/public/presets/toml/*.toml $presetdir
-    ''
-    + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
-      let
-        emulator = stdenv.hostPlatform.emulator buildPackages;
-      in
-      ''
-        installShellCompletion --cmd starship \
-          --bash <(${emulator} $out/bin/starship completions bash) \
-          --fish <(${emulator} $out/bin/starship completions fish) \
-          --zsh <(${emulator} $out/bin/starship completions zsh)
-      ''
-    );
+      installShellCompletion --cmd starship \
+        --bash <(${exe} completions bash) \
+        --fish <(${exe} completions fish) \
+        --zsh <(${exe} completions zsh)
+    '';
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-cxDWaPlNK7POJ3GhA21NlJ6q62bqHdA/4sru5pLkvOA=";
diff --git a/pkgs/by-name/st/strip-ansi/package.nix b/pkgs/by-name/st/strip-ansi/package.nix
index 466046295c80..bfa5861955bb 100644
--- a/pkgs/by-name/st/strip-ansi/package.nix
+++ b/pkgs/by-name/st/strip-ansi/package.nix
@@ -8,8 +8,11 @@
   installShellFiles,
 }:
 let
-  canRunStripAnsi = stdenv.hostPlatform.emulatorAvailable buildPackages;
-  stripAnsiCompletions = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/strip-ansi-completions";
+  stripAnsiCompletions =
+    if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+      "$out/bin/strip-ansi-completions"
+    else
+      lib.getExe' buildPackages.strip-ansi "strip-ansi-completions";
 in
 rustPlatform.buildRustPackage {
   pname = "strip-ansi";
@@ -27,7 +30,7 @@ rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = lib.optionalString canRunStripAnsi ''
+  postInstall = ''
     installShellCompletion --cmd strip-ansi \
       --bash <(${stripAnsiCompletions} bash) \
       --fish <(${stripAnsiCompletions} fish) \
diff --git a/pkgs/by-name/ti/tinymist/package.nix b/pkgs/by-name/ti/tinymist/package.nix
index 31fdd4b8bc5c..aff771d07647 100644
--- a/pkgs/by-name/ti/tinymist/package.nix
+++ b/pkgs/by-name/ti/tinymist/package.nix
@@ -57,17 +57,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=semantic_tokens_full::tests::test"
   ];
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/tinymist"
+        else
+          lib.getExe buildPackages.tinymist;
     in
     ''
       installShellCompletion --cmd tinymist \
-        --bash <(${emulator} $out/bin/tinymist completion bash) \
-        --fish <(${emulator} $out/bin/tinymist completion fish) \
-        --zsh <(${emulator} $out/bin/tinymist completion zsh)
-    ''
-  );
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    '';
 
   nativeInstallCheckInputs = [
     versionCheckHook
diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index 1cc43f5471d0..9a14b3142f91 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -60,17 +60,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/ty"
+        else
+          lib.getExe buildPackages.ty;
     in
     ''
       installShellCompletion --cmd ty \
-        --bash <(${emulator} $out/bin/ty generate-shell-completion bash) \
-        --fish <(${emulator} $out/bin/ty generate-shell-completion fish) \
-        --zsh <(${emulator} $out/bin/ty generate-shell-completion zsh)
-    ''
-  );
+        --bash <(${exe} generate-shell-completion bash) \
+        --fish <(${exe} generate-shell-completion fish) \
+        --zsh <(${exe} generate-shell-completion zsh)
+    '';
 
   passthru = {
     updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index fb6c830c2dda..d8d99b731df5 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -44,17 +44,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Tests require python3
   doCheck = false;
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/uv"
+        else
+          lib.getExe buildPackages.uv;
     in
     ''
       installShellCompletion --cmd uv \
-        --bash <(${emulator} $out/bin/uv generate-shell-completion bash) \
-        --fish <(${emulator} $out/bin/uv generate-shell-completion fish) \
-        --zsh <(${emulator} $out/bin/uv generate-shell-completion zsh)
-    ''
-  );
+        --bash <(${exe} generate-shell-completion bash) \
+        --fish <(${exe} generate-shell-completion fish) \
+        --zsh <(${exe} generate-shell-completion zsh)
+    '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
diff --git a/pkgs/by-name/vr/vrc-get/package.nix b/pkgs/by-name/vr/vrc-get/package.nix
index b29418adadbb..48d726f39c72 100644
--- a/pkgs/by-name/vr/vrc-get/package.nix
+++ b/pkgs/by-name/vr/vrc-get/package.nix
@@ -25,17 +25,19 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-cG6fcSIQ0E1htEM4H914SSKDNRGM5fj52SUoLqRYzoc=";
 
-  # Execute the resulting binary to generate shell completions, using emulation if necessary when cross-compiling.
-  # If no emulator is available, then give up on generating shell completions
   postInstall =
     let
-      vrc-get = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/vrc-get";
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/vrc-get"
+        else
+          lib.getExe buildPackages.vrc-get;
     in
-    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    ''
       installShellCompletion --cmd vrc-get \
-        --bash <(${vrc-get} completion bash) \
-        --fish <(${vrc-get} completion fish) \
-        --zsh <(${vrc-get} completion zsh)
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
     '';
 
   meta = with lib; {
diff --git a/pkgs/by-name/xl/xlsxsql/package.nix b/pkgs/by-name/xl/xlsxsql/package.nix
index 55de4d353cd5..2aa48f501137 100644
--- a/pkgs/by-name/xl/xlsxsql/package.nix
+++ b/pkgs/by-name/xl/xlsxsql/package.nix
@@ -30,17 +30,20 @@ buildGoModule rec {
     installShellFiles
   ];
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/xlsxsql"
+        else
+          lib.getExe buildPackages.xlsxsql;
     in
     ''
       installShellCompletion --cmd xlsxsql \
-        --bash <(${emulator} $out/bin/xlsxsql completion bash) \
-        --fish <(${emulator} $out/bin/xlsxsql completion fish) \
-        --zsh <(${emulator} $out/bin/xlsxsql completion zsh)
-    ''
-  );
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    '';
 
   nativeInstallCheckInputs = [
     versionCheckHook
diff --git a/pkgs/by-name/xo/xo/package.nix b/pkgs/by-name/xo/xo/package.nix
index 8b48b7af165e..578a87b41ee1 100644
--- a/pkgs/by-name/xo/xo/package.nix
+++ b/pkgs/by-name/xo/xo/package.nix
@@ -29,17 +29,20 @@ buildGoModule rec {
     installShellFiles
   ];
 
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+  postInstall =
     let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/xo"
+        else
+          lib.getExe buildPackages.xo;
     in
     ''
       installShellCompletion --cmd xo \
-        --bash <(${emulator} $out/bin/xo completion bash) \
-        --fish <(${emulator} $out/bin/xo completion fish) \
-        --zsh <(${emulator} $out/bin/xo completion zsh)
-    ''
-  );
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    '';
 
   nativeInstallCheckInputs = [
     versionCheckHook
diff --git a/pkgs/by-name/ya/yandex-cloud/package.nix b/pkgs/by-name/ya/yandex-cloud/package.nix
index e45cf8ab738a..65bf8ed918af 100644
--- a/pkgs/by-name/ya/yandex-cloud/package.nix
+++ b/pkgs/by-name/ya/yandex-cloud/package.nix
@@ -5,7 +5,6 @@
   makeBinaryWrapper,
   installShellFiles,
   buildPackages,
-  withShellCompletions ? stdenv.hostPlatform.emulatorAvailable buildPackages,
   # update script
   writers,
   python3Packages,
@@ -17,6 +16,11 @@ let
   pname = "yandex-cloud";
   sources = lib.importJSON ./sources.json;
   inherit (sources) version binaries;
+  exe =
+    if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+      "$out/bin/yc"
+    else
+      lib.getExe buildPackages.yandex-cloud;
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname version;
@@ -32,30 +36,21 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
   ];
 
-  emulator = lib.optionalString (
-    withShellCompletions && !stdenv.buildPlatform.canExecute stdenv.hostPlatform
-  ) (stdenv.hostPlatform.emulator buildPackages);
-
-  installPhase =
-    ''
-      runHook preInstall
-      mkdir -p -- "$out/bin"
-      cp -- "$src" "$out/bin/yc"
-      chmod +x -- "$out/bin/yc"
-    ''
-    + lib.optionalString withShellCompletions ''
-      for shell in bash zsh; do
-        ''${emulator:+"$emulator"} "$out/bin/yc" completion $shell >yc.$shell
-        installShellCompletion yc.$shell
-      done
-    ''
-    + ''
-      makeWrapper "$out/bin/yc" "$out/bin/docker-credential-yc" \
-        --add-flags --no-user-output \
-        --add-flags container \
-        --add-flags docker-credential
-      runHook postInstall
-    '';
+  installPhase = ''
+    runHook preInstall
+    mkdir -p -- "$out/bin"
+    cp -- "$src" "$out/bin/yc"
+    chmod +x -- "$out/bin/yc"
+    for shell in bash zsh; do
+      ${exe} completion $shell >yc.$shell
+      installShellCompletion yc.$shell
+    done
+    makeWrapper "$out/bin/yc" "$out/bin/docker-credential-yc" \
+      --add-flags --no-user-output \
+      --add-flags container \
+      --add-flags docker-credential
+    runHook postInstall
+  '';
 
   passthru = {
     updateScript = writers.writePython3 "${pname}-updater" {
diff --git a/pkgs/by-name/yg/ygot/package.nix b/pkgs/by-name/yg/ygot/package.nix
index 853f88a322a3..8d29b37dc563 100644
--- a/pkgs/by-name/yg/ygot/package.nix
+++ b/pkgs/by-name/yg/ygot/package.nix
@@ -30,22 +30,22 @@ buildGoModule (finalAttrs: {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/gnmidiff"
+        else
+          lib.getExe' buildPackages.ygot "gnmidiff";
+    in
     ''
       # The normal binary names are far too generic
       mv $out/bin/generator $out/bin/ygot_generator
       mv $out/bin/proto_generator $out/bin/ygot_proto_generator
-    ''
-    + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
-      let
-        emulator = stdenv.hostPlatform.emulator buildPackages;
-      in
-      ''
         installShellCompletion --cmd gnmidiff \
-          --bash <(${emulator} $out/bin/gnmidiff completion bash) \
-          --zsh <(${emulator} $out/bin/gnmidiff completion zsh) \
-          --fish <(${emulator} $out/bin/gnmidiff completion fish)
-      ''
-    );
+          --bash <(${exe} completion bash) \
+          --zsh <(${exe} completion zsh) \
+          --fish <(${exe} completion fish)
+    '';
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index 911a956b9c44..ce8ba39cfe7b 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -21,6 +21,11 @@ let
   libPath = lib.makeLibraryPath [
     zlib # libz.so.1
   ];
+  exe =
+    if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+      "$out/bin/rustup"
+    else
+      lib.getExe buildPackages.rustup;
 in
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -111,24 +116,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # tries to create .rustup
     mkdir -p "$out/share/"{bash-completion/completions,fish/vendor_completions.d,zsh/site-functions}
 
-    ${lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
-      let
-        emulator = stdenv.hostPlatform.emulator buildPackages;
-      in
-      ''
-        # generate completion scripts for rustup
-        installShellCompletion --cmd rustup \
-          --bash <(${emulator} $out/bin/rustup completions bash rustup) \
-          --fish <(${emulator} $out/bin/rustup completions fish rustup) \
-          --zsh <(${emulator} $out/bin/rustup completions zsh rustup)
-
-        # generate completion scripts for cargo
-        # Note: fish completion script is not supported.
-        installShellCompletion --cmd cargo \
-          --bash <(${emulator} $out/bin/rustup completions bash cargo) \
-          --zsh <(${emulator} $out/bin/rustup completions zsh cargo)
-      ''
-    )}
+    # generate completion scripts for rustup
+    installShellCompletion --cmd rustup \
+      --bash <(${exe} completions bash rustup) \
+      --fish <(${exe} completions fish rustup) \
+      --zsh <(${exe} completions zsh rustup)
+
+    # generate completion scripts for cargo
+    # Note: fish completion script is not supported.
+    installShellCompletion --cmd cargo \
+      --bash <(${exe} completions bash cargo) \
+      --zsh <(${exe} completions zsh cargo)
 
     # add a wrapper script for ld.lld
     mkdir -p $out/nix-support
