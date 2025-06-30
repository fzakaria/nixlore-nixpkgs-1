From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/30] trial: Use arch theia-electron PKGBUILD package()
Date: Mon, 30 Jun 2025 15:14:44 +0000
Message-ID: <421273.patch.9151a98f0317@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/9151a98f03171fbc3ab53d099575fb561b064aae
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 35 +++++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index a651e0d973cc..cfde9fa8dfe6 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -170,16 +170,45 @@ stdenv.mkDerivation rec {
     # Package directory
     pushd ./applications/electron/dist/linux-unpacked
 
-    mkdir --parents "$out/lib/$pname"
-    cp --recursive ./* "$out/lib/$pname"
+    # Create directory
+    install --directory --mode 755 "$out/usr/lib/$pname"
+
+    # Source code (command-line symlinks dereferenced, if any) and plugins
+    cp --recursive -H --no-preserve=ownership --preserve=mode \
+      ./* \
+      "$out/usr/lib/$pname" \
+      ;
+      # lib node_modules package.json \
+      # plugins \
+    chmod --recursive a+rX,go-w "$out/usr/lib/$pname"
 
     install --verbose -D --mode 444 \
       ./resources/app/resources/icons/WindowIcon/512-512.png \
       "$out/share/pixmaps/$pname.png" \
       ;
+      # "$out/usr/share/pixmaps/$pname.png" \
 
     popd
 
+    install --verbose -D --mode 444 \
+      --target-directory "$out/share/licenses/$pname" \
+      LICENSE* \
+      ;
+      # --target-directory "$out/usr/share/licenses/$pname" \
+
+    makeWrapper '${electron}/bin/electron' "$out/usr/lib/$pname/theia-ide" \
+      --add-flags "$out/usr/lib/$pname/resources/app/" \
+      ;
+
+    install --verbose -D --mode 755 \
+      --target-directory $out/bin/ \
+      $out/usr/lib/$pname/theia-ide{,-electron-app} \
+      ;
+
+    # # Fix chrome-sandbox permissions
+    # chown root "$out/opt/$pname/chrome-sandbox"
+    # chmod 4755 "$out/opt/$pname/chrome-sandbox"
+
     # Executable wrapper
     # makeWrapper '${electron}/bin/electron' "$out/bin/$pname" \
     #   --add-flags "$out/share/lib/$pname/resources/app.asar" \
@@ -225,8 +254,10 @@ stdenv.mkDerivation rec {
             icon = names.icon;
             genericName = "IDE";
             comment = meta.description;
+            # startupNotify = false; # Arch
             startupNotify = true;
             # TODO: Confirm this startupWMClass from artifact / upstream
+            # startupWMClass = electron; # Arch
             startupWMClass = names.short;
             categories = [
               # Theia-IDE / vscode / vscodium are NOT "small Utility applications"
