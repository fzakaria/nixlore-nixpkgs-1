From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] broot: modernize (#362840)
Date: Sat, 04 Jan 2025 06:40:23 +0000
Message-ID: <370796.patch.78803e319510@nixpkgs.nixlore.dev>
In-Reply-To: <370796@nixpkgs.nixlore.dev>
References: <370796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370796/commits/78803e319510255283c071741a111c68ef261d00
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* broot: Darwin cleanups

About withClipboard: the feature both compiles and works perfectly on Darwin now.

* broot: clean up buildInputs

libxcb is no longer a dependency, according to the latest Cargo.lock, xcb-sys been replaced with x11rb

* broot: move to pkgs/by-name

(cherry picked from commit 386044c2082ec86ac814e2c7cc84fdf25416f90a)
---
 pkgs/by-name/br/broot/package.nix | 93 +++++++++++++++++++++++++++++
 pkgs/tools/misc/broot/default.nix | 99 -------------------------------
 pkgs/top-level/all-packages.nix   |  4 --
 3 files changed, 93 insertions(+), 103 deletions(-)
 create mode 100644 pkgs/by-name/br/broot/package.nix
 delete mode 100644 pkgs/tools/misc/broot/default.nix

diff --git a/pkgs/by-name/br/broot/package.nix b/pkgs/by-name/br/broot/package.nix
new file mode 100644
index 000000000000..c1c705a7d40b
--- /dev/null
+++ b/pkgs/by-name/br/broot/package.nix
@@ -0,0 +1,93 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, installShellFiles
+, makeWrapper
+, pkg-config
+, libgit2
+, oniguruma
+, zlib
+, buildPackages
+, withClipboard ? true
+, withTrash ? !stdenv.hostPlatform.isDarwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "broot";
+  version = "1.44.2";
+
+  src = fetchFromGitHub {
+    owner = "Canop";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-rMAGnC1CcHYPLh199a+aKgVdm/xheUQIRSvF+HqeZQE=";
+  };
+
+  cargoHash = "sha256-DVH7dKJEkyBnjNtLK/xfO+Hlw+rr3wTKqyooj5JM2is=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+    pkg-config
+  ];
+
+  # TODO: once https://github.com/Canop/broot/issues/956 is released, oniguruma can be removed.
+  buildInputs = [ libgit2 oniguruma ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    zlib
+  ];
+
+  buildFeatures = lib.optionals withTrash [ "trash" ] ++ lib.optionals withClipboard [ "clipboard" ];
+
+  RUSTONIG_SYSTEM_LIBONIG = true;
+
+  postPatch = ''
+    # Fill the version stub in the man page. We can't fill the date
+    # stub reproducibly.
+    substitute man/page man/broot.1 \
+      --replace "#version" "${version}"
+  '';
+
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    # Install shell function for bash.
+    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function bash > br.bash
+    install -Dm0444 -t $out/etc/profile.d br.bash
+
+    # Install shell function for zsh.
+    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function zsh > br.zsh
+    install -Dm0444 br.zsh $out/share/zsh/site-functions/br
+
+    # Install shell function for fish
+    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function fish > br.fish
+    install -Dm0444 -t $out/share/fish/vendor_functions.d br.fish
+
+  '' + ''
+    # install shell completion files
+    OUT_DIR=$releaseDir/build/broot-*/out
+
+    installShellCompletion --bash $OUT_DIR/{br,broot}.bash
+    installShellCompletion --fish $OUT_DIR/{br,broot}.fish
+    installShellCompletion --zsh $OUT_DIR/{_br,_broot}
+
+    installManPage man/broot.1
+
+    # Do not nag users about installing shell integration, since
+    # it is impure.
+    wrapProgram $out/bin/broot \
+      --set BR_INSTALL no
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/broot --version | grep "${version}"
+  '';
+
+  meta = with lib; {
+    description = "Interactive tree view, a fuzzy search, a balanced BFS descent and customizable commands";
+    homepage = "https://dystroy.org/broot/";
+    changelog = "https://github.com/Canop/broot/releases/tag/v${version}";
+    maintainers = with maintainers; [ dywedir ];
+    license = with licenses; [ mit ];
+    mainProgram = "broot";
+  };
+}
diff --git a/pkgs/tools/misc/broot/default.nix b/pkgs/tools/misc/broot/default.nix
deleted file mode 100644
index 38fc65a74d6c..000000000000
--- a/pkgs/tools/misc/broot/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, installShellFiles
-, makeWrapper
-, pkg-config
-, libgit2
-, oniguruma
-, libiconv
-, Foundation
-, Security
-, xorg
-, zlib
-, buildPackages
-, withClipboard ? !stdenv.hostPlatform.isDarwin
-, withTrash ? !stdenv.hostPlatform.isDarwin
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "broot";
-  version = "1.44.2";
-
-  src = fetchFromGitHub {
-    owner = "Canop";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-rMAGnC1CcHYPLh199a+aKgVdm/xheUQIRSvF+HqeZQE=";
-  };
-
-  cargoHash = "sha256-DVH7dKJEkyBnjNtLK/xfO+Hlw+rr3wTKqyooj5JM2is=";
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-    pkg-config
-  ];
-
-  buildInputs = [ libgit2 oniguruma xorg.libxcb ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Foundation
-    libiconv
-    Security
-    zlib
-  ];
-
-  buildFeatures = lib.optionals withTrash [ "trash" ] ++ lib.optionals withClipboard [ "clipboard" ];
-
-  RUSTONIG_SYSTEM_LIBONIG = true;
-
-  postPatch = ''
-    # Fill the version stub in the man page. We can't fill the date
-    # stub reproducibly.
-    substitute man/page man/broot.1 \
-      --replace "#version" "${version}"
-  '';
-
-  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
-    # Install shell function for bash.
-    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function bash > br.bash
-    install -Dm0444 -t $out/etc/profile.d br.bash
-
-    # Install shell function for zsh.
-    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function zsh > br.zsh
-    install -Dm0444 br.zsh $out/share/zsh/site-functions/br
-
-    # Install shell function for fish
-    ${stdenv.hostPlatform.emulator buildPackages} $out/bin/broot --print-shell-function fish > br.fish
-    install -Dm0444 -t $out/share/fish/vendor_functions.d br.fish
-
-  '' + ''
-    # install shell completion files
-    OUT_DIR=$releaseDir/build/broot-*/out
-
-    installShellCompletion --bash $OUT_DIR/{br,broot}.bash
-    installShellCompletion --fish $OUT_DIR/{br,broot}.fish
-    installShellCompletion --zsh $OUT_DIR/{_br,_broot}
-
-    installManPage man/broot.1
-
-    # Do not nag users about installing shell integration, since
-    # it is impure.
-    wrapProgram $out/bin/broot \
-      --set BR_INSTALL no
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/broot --version | grep "${version}"
-  '';
-
-  meta = with lib; {
-    description = "Interactive tree view, a fuzzy search, a balanced BFS descent and customizable commands";
-    homepage = "https://dystroy.org/broot/";
-    changelog = "https://github.com/Canop/broot/releases/tag/v${version}";
-    maintainers = with maintainers; [ dywedir ];
-    license = with licenses; [ mit ];
-    mainProgram = "broot";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29e20c82c5be..7e93c94aff54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2094,10 +2094,6 @@ with pkgs;
 
   brasero = callPackage ../tools/cd-dvd/brasero/wrapper.nix { };
 
-  broot = callPackage ../tools/misc/broot {
-    inherit (darwin.apple_sdk.frameworks) Foundation Security;
-  };
-
   ssdfs-utils = callPackage ../tools/filesystems/ssdfs-utils { };
 
   btlejack = python3Packages.callPackage ../applications/radio/btlejack { };
