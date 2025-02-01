From: "Paul Mulders" <justinkb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mathematica: fix non-webdoc installs
Date: Sat, 01 Feb 2025 09:40:28 +0000
Message-ID: <378480.patch.08e5c844405c@nixpkgs.nixlore.dev>
In-Reply-To: <378480@nixpkgs.nixlore.dev>
References: <378480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378480/commits/08e5c844405c36fcbd845374d0c5fef2970dc733
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mathematica/generic.nix            | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
index c734e891f39c..b30d09e73689 100644
--- a/pkgs/applications/science/math/mathematica/generic.nix
+++ b/pkgs/applications/science/math/mathematica/generic.nix
@@ -49,6 +49,7 @@
   zlib,
   # options
   cudaSupport,
+  rsync,
 }:
 
 let
@@ -82,6 +83,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     autoPatchelfHook
     makeWrapper
+    rsync
   ] ++ lib.optional cudaSupport addDriverRunpath;
 
   buildInputs =
@@ -201,6 +203,17 @@ stdenv.mkDerivation {
     XDG_DATA_HOME="$out/share" HOME="$TMPDIR/home" vernierLink=y \
       ./$INSTALLER -execdir="$out/bin" -targetdir="$out/libexec/Mathematica" -auto -verbose -createdir=y
 
+    DOC_INSTALLER_BUNDLE_DIR="$TMPDIR/Unix/.bundle/Unix/Installer"
+    if [ -d "$DOC_INSTALLER_BUNDLE_DIR" ]; then
+      # newer installer, bundles Documentation installer separately
+      cd "$DOC_INSTALLER_BUNDLE_DIR"
+      DOCTMP=$(mktemp -d -p "$TMPDIR")
+      patchShebangs ./MathInstaller
+      sed -i 's/`hostname`/""/' ./MathInstaller
+      HOME="$TMPDIR/home" ./MathInstaller -targetdir="$DOCTMP" -auto -verbose
+      rsync -a "$DOCTMP/Documentation/English" "$out/libexec/Mathematica/Documentation/"
+    fi
+
     # Check if Installer produced any errors
     errLog="$out/libexec/Mathematica/InstallErrors"
     if [ -f "$errLog" ]; then
