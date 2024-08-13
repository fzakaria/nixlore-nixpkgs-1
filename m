From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacsPackages.lspce: rewrite it as a single derivation
Date: Tue, 13 Aug 2024 21:07:07 +0000
Message-ID: <334476.patch.153dcf6f47e8@nixpkgs.nixlore.dev>
In-Reply-To: <334476@nixpkgs.nixlore.dev>
References: <334476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334476/commits/153dcf6f47e866a25d3508837680e77604ce4e2d
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, this package is implemented as two derivations, which is
inconvenient for overriding.  This patch uses hooks from rustPlatform
to implement it as a single derivation, which can be overridden like
any other Rust packages.
---
 .../manual-packages/lspce/module.nix          |  40 -------
 .../manual-packages/lspce/package.nix         | 102 ++++++++++++++++--
 2 files changed, 92 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix
deleted file mode 100644
index 1a1f8612f64e..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "lspce-module";
-  version = "1.1.0-unstable-2024-07-14";
-
-  src = fetchFromGitHub {
-    owner = "zbelial";
-    repo = "lspce";
-    rev = "fd320476df89cfd5d10f1b70303c891d3b1e3c81";
-    hash = "sha256-KnERYq/CvJhJIdQkpH/m82t9KFMapPl+CyZkYyujslU=";
-  };
-
-  cargoHash = "sha256-I2OobRu1hc6xc4bRrIO1FImPYBbFy1jXPcTsivbbskk=";
-
-  checkFlags = [
-    # flaky test
-    "--skip=msg::tests::serialize_request_with_null_params"
-  ];
-
-  # rename module without changing either suffix or location
-  # use for loop because there seems to be two modules on darwin systems
-  # https://github.com/zbelial/lspce/issues/7#issue-1783708570
-  postInstall = ''
-    for f in $out/lib/*; do
-      mv --verbose $f $out/lib/lspce-module.''${f##*.}
-    done
-  '';
-
-  meta = {
-    homepage = "https://github.com/zbelial/lspce";
-    description = "LSP Client for Emacs implemented as a module using Rust";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
index 78325d90bf78..1046c5701394 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
@@ -1,19 +1,27 @@
 {
   lib,
-  callPackage,
   f,
   markdown-mode,
   melpaBuild,
   nix-update-script,
   yasnippet,
+  fetchFromGitHub,
+  rustPlatform,
 }:
 
 let
-  lspce-module = callPackage ./module.nix { };
+  src = fetchFromGitHub {
+    owner = "zbelial";
+    repo = "lspce";
+    rev = "fd320476df89cfd5d10f1b70303c891d3b1e3c81";
+    hash = "sha256-KnERYq/CvJhJIdQkpH/m82t9KFMapPl+CyZkYyujslU=";
+  };
 in
 melpaBuild {
   pname = "lspce";
-  inherit (lspce-module) version src meta;
+  version = "1.1.0-unstable-2024-07-14";
+
+  inherit src;
 
   packageRequires = [
     f
@@ -21,14 +29,88 @@ melpaBuild {
     yasnippet
   ];
 
-  # to compile lspce.el, it needs lspce-module.so
-  files = ''(:defaults "${lib.getLib lspce-module}/lib/lspce-module.*")'';
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    hash = "sha256-BMbkdWsVSXRNt8kqOs05376cGnGnivHGvEugX0p3bVc=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.cargoBuildHook
+    rustPlatform.cargoInstallHook
+    rustPlatform.cargoCheckHook
+  ];
+
+  cargoBuildType = "release";
+
+  # Copy the default buildPhase here and switch cd to pushd/popd in
+  # order to not cause rebuild of other Emacs lisp packages.
+  buildPhase = ''
+    runHook preBuild
+
+    pushd "$NIX_BUILD_TOP"
+
+    emacs --batch -Q \
+        -L "$NIX_BUILD_TOP/package-build" \
+        -l "$melpa2nix" \
+        -f melpa2nix-build-package \
+        $ename $melpaVersion $commit
+
+    popd
+
+    runHook postBuild
+  '';
+
+  # Copy the default installPhase here because adding the dynamic
+  # module to the package tarball needs to be done at a specific time,
+  # i.e., between cargoInstallHook and elpa2nix-install-package.
+  # It cannot be done in preInstall because preInstall, as an implicit
+  # string hook, runs before cargoInstallHook, as a hook in
+  # preInstallHooks.
+  installPhase = ''
+    runHook preInstall
+
+    archive="$NIX_BUILD_TOP/packages/$ename-$melpaVersion.el"
+    if [ ! -f "$archive" ]; then
+        archive="$NIX_BUILD_TOP/packages/$ename-$melpaVersion.tar"
+    fi
+
+    echo "add the dynamic module to the package tarball because it is needed for compilation"
+    # rename module without changing suffix
+    # use for loop because there seem to be two modules on darwin systems
+    # https://github.com/zbelial/lspce/issues/7#issue-1783708570
+    tmp_content_directory=$ename-$melpaVersion
+    mkdir $tmp_content_directory
+    for f in $out/lib/*; do
+      mv --verbose $f $tmp_content_directory/lspce-module.''${f##*.}
+      tar --verbose --append --file=$archive $tmp_content_directory/lspce-module.''${f##*.}
+    done
+    rmdir --verbose $out/lib
+    unset tmp_content_directory
+
+    emacs --batch -Q \
+        -l "$elpa2nix" \
+        -f elpa2nix-install-package \
+        "$archive" "$out/share/emacs/site-lisp/elpa"
+
+    runHook postInstall
+  '';
+
+  doCheck = true;
+  cargoCheckType = "release";
+  checkFlags = [
+    # flaky test
+    "--skip=msg::tests::serialize_request_with_null_params"
+  ];
 
   passthru = {
-    inherit lspce-module;
-    updateScript = nix-update-script {
-      attrPath = "emacsPackages.lspce.lspce-module";
-      extraArgs = [ "--version=branch" ];
-    };
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  };
+
+  meta = {
+    homepage = "https://github.com/zbelial/lspce";
+    description = "LSP Client for Emacs implemented as a module using Rust";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
   };
 }
