From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dub: migrate to pkgs/by-name
Date: Wed, 06 Mar 2024 01:30:41 +0000
Message-ID: <293624.patch.0b72bdc88d98@nixpkgs.nixlore.dev>
In-Reply-To: <293624@nixpkgs.nixlore.dev>
References: <293624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293624/commits/0b72bdc88d98b724a7efc71c205781c3007f0df1
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dub/package.nix               | 158 ++++++++++++++++++
 .../tools/build-managers/dub/default.nix      | 158 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 158 insertions(+), 160 deletions(-)
 create mode 100644 pkgs/by-name/du/dub/package.nix
 delete mode 100644 pkgs/development/tools/build-managers/dub/default.nix

diff --git a/pkgs/by-name/du/dub/package.nix b/pkgs/by-name/du/dub/package.nix
new file mode 100644
index 000000000000..d815a9515dc6
--- /dev/null
+++ b/pkgs/by-name/du/dub/package.nix
@@ -0,0 +1,158 @@
+{ lib, stdenv, fetchFromGitHub, curl, libevent, rsync, ldc, dcompiler ? ldc }:
+
+assert dcompiler != null;
+
+stdenv.mkDerivation rec {
+  pname = "dub";
+  version = "1.33.0";
+
+  enableParallelBuilding = true;
+
+  src = fetchFromGitHub {
+    owner = "dlang";
+    repo = "dub";
+    rev = "v${version}";
+    sha256 = "sha256-4Mha7WF6cg3DIccfpvOnheuvgfziv/7wo8iFsPXO4yY=";
+  };
+
+  dubvar = "\\$DUB";
+  postPatch = ''
+    patchShebangs test
+
+
+    # Can be removed with https://github.com/dlang/dub/pull/1368
+    substituteInPlace test/fetchzip.sh \
+        --replace "dub remove" "\"${dubvar}\" remove"
+  '';
+
+  nativeBuildInputs = [ dcompiler libevent rsync ];
+  buildInputs = [ curl ];
+
+  buildPhase = ''
+    for dc_ in dmd ldmd2 gdmd; do
+      echo "... check for D compiler $dc_ ..."
+      dc=$(type -P $dc_ || echo "")
+      if [ ! "$dc" == "" ]; then
+        break
+      fi
+    done
+    if [ "$dc" == "" ]; then
+      exit "Error: could not find D compiler"
+    fi
+    echo "$dc_ found and used as D compiler to build $pname"
+    $dc ./build.d
+    ./build
+  '';
+
+  doCheck = !stdenv.isDarwin;
+
+  checkPhase = ''
+    export DUB=$NIX_BUILD_TOP/source/bin/dub
+    export PATH=$PATH:$NIX_BUILD_TOP/source/bin/
+    export DC=${dcompiler.out}/bin/${if dcompiler.pname=="ldc" then "ldc2" else dcompiler.pname}
+    echo "DC out --> $DC"
+    export HOME=$TMP
+
+    rm -rf test/issue502-root-import
+    rm test/issue674-concurrent-dub.sh
+    rm test/issue672-upgrade-optional.sh
+    rm test/issue990-download-optional-selected.sh
+    rm test/issue877-auto-fetch-package-on-run.sh
+    rm test/issue1037-better-dependency-messages.sh
+    rm test/issue1416-maven-repo-pkg-supplier.sh
+    rm test/issue1180-local-cache-broken.sh
+    rm test/issue1574-addcommand.sh
+    rm test/issue1524-maven-upgrade-dependency-tree.sh
+    rm test/issue1773-lint.sh
+
+    rm test/ddox.sh
+    rm test/fetchzip.sh
+    rm test/feat663-search.sh
+    rm -rf test/git-dependency
+    rm test/interactive-remove.sh
+    rm test/timeout.sh
+    rm test/version-spec.sh
+    rm test/0-init-multi.sh
+    rm test/0-init-multi-json.sh
+    rm test/4-describe-data-1-list.sh
+    rm test/4-describe-data-3-zero-delim.sh
+    rm test/4-describe-import-paths.sh
+    rm test/4-describe-string-import-paths.sh
+    rm test/4-describe-json.sh
+    rm test/5-convert-stdout.sh
+    rm test/issue1003-check-empty-ld-flags.sh
+    rm test/issue103-single-file-package.sh
+    rm test/issue1040-run-with-ver.sh
+    rm test/issue1091-bogus-rebuild.sh
+    rm test/issue1194-warn-wrong-subconfig.sh
+    rm test/issue1277.sh
+    rm test/issue1372-ignore-files-in-hidden-dirs.sh
+    rm test/issue1447-build-settings-vars.sh
+    rm test/issue1531-toolchain-requirements.sh
+    rm test/issue346-redundant-flags.sh
+    rm test/issue361-optional-deps.sh
+    rm test/issue564-invalid-upgrade-dependency.sh
+    rm test/issue586-subpack-dep.sh
+    rm test/issue616-describe-vs-generate-commands.sh
+    rm test/issue686-multiple-march.sh
+    rm test/issue813-fixed-dependency.sh
+    rm test/issue813-pure-sub-dependency.sh
+    rm test/issue820-extra-fields-after-convert.sh
+    rm test/issue923-subpackage-deps.sh
+    rm test/single-file-sdl-default-name.sh
+    rm test/subpackage-common-with-sourcefile-globbing.sh
+    rm test/issue934-path-dep.sh
+    rm -r test/issue2258-dynLib-exe-dep # requires files below
+    rm -r test/1-dynLib-simple
+    rm -r test/1-exec-simple-package-json
+    rm -r test/1-exec-simple
+    rm -r test/1-staticLib-simple
+    rm -r test/2-dynLib-dep
+    rm -r test/2-staticLib-dep
+    rm -r test/2-dynLib-with-staticLib-dep
+    rm -r test/2-sourceLib-dep/
+    rm -r test/3-copyFiles
+    rm -r test/custom-source-main-bug487
+    rm -r test/custom-unittest
+    rm -r test/issue1262-version-inheritance-diamond
+    rm -r test/issue1003-check-empty-ld-flags
+    rm -r test/ignore-hidden-1
+    rm -r test/ignore-hidden-2
+    rm -r test/issue1427-betterC
+    rm -r test/issue130-unicode-*
+    rm -r test/issue1262-version-inheritance
+    rm -r test/issue1372-ignore-files-in-hidden-dirs
+    rm -r test/issue1350-transitive-none-deps
+    rm -r test/issue1775
+    rm -r test/issue1447-build-settings-vars
+    rm -r test/issue1408-inherit-linker-files
+    rm -r test/issue1551-var-escaping
+    rm -r test/issue754-path-selection-fail
+    rm -r test/issue1788-incomplete-string-import-override
+    rm -r test/subpackage-ref
+    rm -r test/issue777-bogus-path-dependency
+    rm -r test/issue959-path-based-subpack-dep
+    rm -r test/issue97-targettype-none-nodeps
+    rm -r test/issue97-targettype-none-onerecipe
+    rm -r test/path-subpackage-ref
+    rm -r test/sdl-package-simple
+    rm -r test/dpath-variable # requires execution of dpath-variable.sh
+    rm -r test/use-c-sources
+
+    ./test/run-unittest.sh
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/dub $out/bin
+  '';
+
+  meta = with lib; {
+    description = "Package and build manager for D applications and libraries";
+    mainProgram = "dub";
+    homepage = "https://code.dlang.org/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jtbx ];
+    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+  };
+}
diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
deleted file mode 100644
index d815a9515dc6..000000000000
--- a/pkgs/development/tools/build-managers/dub/default.nix
+++ /dev/null
@@ -1,158 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, curl, libevent, rsync, ldc, dcompiler ? ldc }:
-
-assert dcompiler != null;
-
-stdenv.mkDerivation rec {
-  pname = "dub";
-  version = "1.33.0";
-
-  enableParallelBuilding = true;
-
-  src = fetchFromGitHub {
-    owner = "dlang";
-    repo = "dub";
-    rev = "v${version}";
-    sha256 = "sha256-4Mha7WF6cg3DIccfpvOnheuvgfziv/7wo8iFsPXO4yY=";
-  };
-
-  dubvar = "\\$DUB";
-  postPatch = ''
-    patchShebangs test
-
-
-    # Can be removed with https://github.com/dlang/dub/pull/1368
-    substituteInPlace test/fetchzip.sh \
-        --replace "dub remove" "\"${dubvar}\" remove"
-  '';
-
-  nativeBuildInputs = [ dcompiler libevent rsync ];
-  buildInputs = [ curl ];
-
-  buildPhase = ''
-    for dc_ in dmd ldmd2 gdmd; do
-      echo "... check for D compiler $dc_ ..."
-      dc=$(type -P $dc_ || echo "")
-      if [ ! "$dc" == "" ]; then
-        break
-      fi
-    done
-    if [ "$dc" == "" ]; then
-      exit "Error: could not find D compiler"
-    fi
-    echo "$dc_ found and used as D compiler to build $pname"
-    $dc ./build.d
-    ./build
-  '';
-
-  doCheck = !stdenv.isDarwin;
-
-  checkPhase = ''
-    export DUB=$NIX_BUILD_TOP/source/bin/dub
-    export PATH=$PATH:$NIX_BUILD_TOP/source/bin/
-    export DC=${dcompiler.out}/bin/${if dcompiler.pname=="ldc" then "ldc2" else dcompiler.pname}
-    echo "DC out --> $DC"
-    export HOME=$TMP
-
-    rm -rf test/issue502-root-import
-    rm test/issue674-concurrent-dub.sh
-    rm test/issue672-upgrade-optional.sh
-    rm test/issue990-download-optional-selected.sh
-    rm test/issue877-auto-fetch-package-on-run.sh
-    rm test/issue1037-better-dependency-messages.sh
-    rm test/issue1416-maven-repo-pkg-supplier.sh
-    rm test/issue1180-local-cache-broken.sh
-    rm test/issue1574-addcommand.sh
-    rm test/issue1524-maven-upgrade-dependency-tree.sh
-    rm test/issue1773-lint.sh
-
-    rm test/ddox.sh
-    rm test/fetchzip.sh
-    rm test/feat663-search.sh
-    rm -rf test/git-dependency
-    rm test/interactive-remove.sh
-    rm test/timeout.sh
-    rm test/version-spec.sh
-    rm test/0-init-multi.sh
-    rm test/0-init-multi-json.sh
-    rm test/4-describe-data-1-list.sh
-    rm test/4-describe-data-3-zero-delim.sh
-    rm test/4-describe-import-paths.sh
-    rm test/4-describe-string-import-paths.sh
-    rm test/4-describe-json.sh
-    rm test/5-convert-stdout.sh
-    rm test/issue1003-check-empty-ld-flags.sh
-    rm test/issue103-single-file-package.sh
-    rm test/issue1040-run-with-ver.sh
-    rm test/issue1091-bogus-rebuild.sh
-    rm test/issue1194-warn-wrong-subconfig.sh
-    rm test/issue1277.sh
-    rm test/issue1372-ignore-files-in-hidden-dirs.sh
-    rm test/issue1447-build-settings-vars.sh
-    rm test/issue1531-toolchain-requirements.sh
-    rm test/issue346-redundant-flags.sh
-    rm test/issue361-optional-deps.sh
-    rm test/issue564-invalid-upgrade-dependency.sh
-    rm test/issue586-subpack-dep.sh
-    rm test/issue616-describe-vs-generate-commands.sh
-    rm test/issue686-multiple-march.sh
-    rm test/issue813-fixed-dependency.sh
-    rm test/issue813-pure-sub-dependency.sh
-    rm test/issue820-extra-fields-after-convert.sh
-    rm test/issue923-subpackage-deps.sh
-    rm test/single-file-sdl-default-name.sh
-    rm test/subpackage-common-with-sourcefile-globbing.sh
-    rm test/issue934-path-dep.sh
-    rm -r test/issue2258-dynLib-exe-dep # requires files below
-    rm -r test/1-dynLib-simple
-    rm -r test/1-exec-simple-package-json
-    rm -r test/1-exec-simple
-    rm -r test/1-staticLib-simple
-    rm -r test/2-dynLib-dep
-    rm -r test/2-staticLib-dep
-    rm -r test/2-dynLib-with-staticLib-dep
-    rm -r test/2-sourceLib-dep/
-    rm -r test/3-copyFiles
-    rm -r test/custom-source-main-bug487
-    rm -r test/custom-unittest
-    rm -r test/issue1262-version-inheritance-diamond
-    rm -r test/issue1003-check-empty-ld-flags
-    rm -r test/ignore-hidden-1
-    rm -r test/ignore-hidden-2
-    rm -r test/issue1427-betterC
-    rm -r test/issue130-unicode-*
-    rm -r test/issue1262-version-inheritance
-    rm -r test/issue1372-ignore-files-in-hidden-dirs
-    rm -r test/issue1350-transitive-none-deps
-    rm -r test/issue1775
-    rm -r test/issue1447-build-settings-vars
-    rm -r test/issue1408-inherit-linker-files
-    rm -r test/issue1551-var-escaping
-    rm -r test/issue754-path-selection-fail
-    rm -r test/issue1788-incomplete-string-import-override
-    rm -r test/subpackage-ref
-    rm -r test/issue777-bogus-path-dependency
-    rm -r test/issue959-path-based-subpack-dep
-    rm -r test/issue97-targettype-none-nodeps
-    rm -r test/issue97-targettype-none-onerecipe
-    rm -r test/path-subpackage-ref
-    rm -r test/sdl-package-simple
-    rm -r test/dpath-variable # requires execution of dpath-variable.sh
-    rm -r test/use-c-sources
-
-    ./test/run-unittest.sh
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp bin/dub $out/bin
-  '';
-
-  meta = with lib; {
-    description = "Package and build manager for D applications and libraries";
-    mainProgram = "dub";
-    homepage = "https://code.dlang.org/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jtbx ];
-    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ad8d6d20c1c..07073ce6146a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7408,8 +7408,6 @@ with pkgs;
 
   dt-schema = callPackage ../development/tools/dt-schema { };
 
-  dub = callPackage ../development/tools/build-managers/dub { };
-
   inherit (import ../build-support/dlang/dub-support.nix { inherit callPackage; })
     buildDubPackage dub-to-nix;
 
