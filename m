From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] vcpkg{,-tool}: move large part of the wrapper to vcpkg-tool
Date: Mon, 01 Jul 2024 18:24:35 +0000
Message-ID: <323866.patch.336e65d4a8dc@nixpkgs.nixlore.dev>
In-Reply-To: <323866@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866/commits/336e65d4a8dca16968ab24c1b89e08a5484d1561
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcpkg-tool/package.nix | 23 +++++++++++++++++++----
 pkgs/by-name/vc/vcpkg/package.nix      | 24 ++++++++----------------
 2 files changed, 27 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
index 6882589f2c13..026273f781a1 100644
--- a/pkgs/by-name/vc/vcpkg-tool/package.nix
+++ b/pkgs/by-name/vc/vcpkg-tool/package.nix
@@ -7,7 +7,6 @@
 , fmt
 , git
 , gzip
-, makeWrapper
 , meson
 , ninja
 , openssh
@@ -30,7 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     ninja
-    makeWrapper
   ];
 
   buildInputs = [
@@ -47,7 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-DVCPKG_DEPENDENCY_CMAKERC=ON"
   ];
 
-  postFixup = let
+
+  # vcpkg needs two directories to write to that is independent of installation directory.
+  # Since vcpkg already creates $HOME/.vcpkg/ we use that to create a root where vcpkg can write into.
+  passAsFile = [ "vcpkgWrapper" ];
+  vcpkgWrapper = let
     # These are the most common binaries used by vcpkg
     # Extra binaries can be added via overlay when needed
     runtimeDeps = [
@@ -63,7 +65,20 @@ stdenv.mkDerivation (finalAttrs: {
       zstd
     ] ++ extraRuntimeDeps;
   in ''
-    wrapProgram $out/bin/vcpkg --prefix PATH ${lib.makeBinPath runtimeDeps}
+    vcpkg_writable_path="$HOME/.vcpkg/root/"
+
+    export PATH="${lib.makeBinPath runtimeDeps}''${PATH:+":$PATH"}"
+
+    "${placeholder "out"}/bin/vcpkg" \
+      --x-downloads-root="$vcpkg_writable_path"/downloads \
+      --x-buildtrees-root="$vcpkg_writable_path"/buildtrees \
+      --x-packages-root="$vcpkg_writable_path"/packages \
+      "$@"
+  '';
+
+  postFixup = ''
+    mv "$out/bin/vcpkg" "$out/bin/.vcpkg-wrapped"
+    install -Dm555 "$vcpkgWrapperPath" "$out/bin/vcpkg"
   '';
 
   meta = {
diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
index ed2df2e36f76..78b453b74b93 100644
--- a/pkgs/by-name/vc/vcpkg/package.nix
+++ b/pkgs/by-name/vc/vcpkg/package.nix
@@ -2,7 +2,7 @@
 , stdenvNoCC
 , lib
 , vcpkg-tool
-, writeShellScript
+, makeWrapper
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -16,25 +16,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-eDpMGDtC44eh0elLWV0r1H/WbpVdZ5qMedKh7Ct50Cs=";
   };
 
-  installPhase = let
-    # vcpkg needs two directories to write to that is independent of installation directory.
-    # Since vcpkg already creates $HOME/.vcpkg/ we use that to create a root where vcpkg can write into.
-    vcpkgScript = writeShellScript "vcpkg" ''
-      vcpkg_writable_path="$HOME/.vcpkg/root/"
-
-      VCPKG_ROOT="@out@/share/vcpkg" ${vcpkg-tool}/bin/vcpkg \
-        --x-downloads-root="$vcpkg_writable_path"/downloads \
-        --x-buildtrees-root="$vcpkg_writable_path"/buildtrees \
-        --x-packages-root="$vcpkg_writable_path"/packages \
-        "$@"
-      '';
-    in ''
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
       runHook preInstall
 
       mkdir -p $out/bin $out/share/vcpkg/scripts/buildsystems
       cp --preserve=mode -r ./{docs,ports,triplets,scripts,.vcpkg-root,versions,LICENSE.txt} $out/share/vcpkg/
-      substitute ${vcpkgScript} $out/bin/vcpkg --subst-var-by out $out
-      chmod +x $out/bin/vcpkg
+
+      makeWrapper "${vcpkg-tool}/bin/vcpkg" "$out/bin/vcpkg" \
+        --set-default VCPKG_ROOT "$out/share/vcpkg"
+
       ln -s $out/bin/vcpkg $out/share/vcpkg/vcpkg
       touch $out/share/vcpkg/vcpkg.disable-metrics
 
