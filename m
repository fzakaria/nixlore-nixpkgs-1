From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simulide: fix darwin build
Date: Tue, 25 Feb 2025 12:21:26 +0000
Message-ID: <384999.patch.6a1e1423a887@nixpkgs.nixlore.dev>
In-Reply-To: <384999@nixpkgs.nixlore.dev>
References: <384999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384999/commits/6a1e1423a88740ea0e6e8dc496d340882e22ff8e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../simulide/clang-fix-protected-field.patch  | 15 +++++++
 pkgs/by-name/si/simulide/package.nix          | 45 ++++++++++++++++---
 2 files changed, 54 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/si/simulide/clang-fix-protected-field.patch

diff --git a/pkgs/by-name/si/simulide/clang-fix-protected-field.patch b/pkgs/by-name/si/simulide/clang-fix-protected-field.patch
new file mode 100644
index 000000000000..a03c8871e13d
--- /dev/null
+++ b/pkgs/by-name/si/simulide/clang-fix-protected-field.patch
@@ -0,0 +1,15 @@
+diff --git a/src/mcusim/mcuinterface.h b/src/mcusim/mcuinterface.h
+index cc5e24b..78871de 100644
+--- a/src/mcusim/mcuinterface.h
++++ b/src/mcusim/mcuinterface.h
+@@ -73,8 +73,9 @@ class McuInterface : public eElement
+         bool stepOne( int line );
+         virtual void stepCpu()=0;
+
+-    protected:
++    public:
+  static McuInterface* m_pSelf;
++    protected:
+
+         QString m_firmware;     // firmware file loaded
+         QString m_device;
diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index 2e4791bd9ab5..29d75bbb72ff 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -67,17 +67,29 @@ stdenv.mkDerivation {
   version = "${versionNum}-${release}";
   inherit src;
 
+  patches = lib.optionals (versionNum == "1.0.0") [
+    # a static field was declared as protected but was accessed
+    # from a place where it would have had to be public
+    # this is only an error when using clang, gcc is more lenient
+    ./clang-fix-protected-field.patch
+  ];
+
   postPatch = ''
     sed -i resources/simulide.desktop \
       -e "s|^Exec=.*$|Exec=simulide|" \
       -e "s|^Icon=.*$|Icon=simulide|"
 
     # Note: older versions don't have REV_NO
+    # Note: the project file hardcodes a homebrew gcc compiler when using darwin
+    #       which we don't want, so we just delete the relevant lines
     sed -i SimulIDE.pr* \
       -e "s|^VERSION = .*$|VERSION = ${versionNum}|" \
       -e "s|^RELEASE = .*$|RELEASE = ${release'}|" \
       -e "s|^REV_NO = .*$|REV_NO = ${rev}|" \
-      -e "s|^BUILD_DATE = .*$|BUILD_DATE = ??-??-??|"
+      -e "s|^BUILD_DATE = .*$|BUILD_DATE = ??????|" \
+      -e "/QMAKE_CC/d" \
+      -e "/QMAKE_CXX/d" \
+      -e "/QMAKE_LINK/d"
 
     ${lib.optionalString (lib.versionOlder versionNum "1.0.0") ''
       # GCC 13 needs the <cstdint> header explicitly included
@@ -108,19 +120,27 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 ../resources/simulide.desktop $out/share/applications/simulide.desktop
-    install -Dm644 ../${iconPath} $out/share/icons/hicolor/256x256/apps/simulide.png
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 ../resources/simulide.desktop $out/share/applications/simulide.desktop
+      install -Dm644 ../${iconPath} $out/share/icons/hicolor/256x256/apps/simulide.png
+    ''}
 
-    mkdir -p $out/share/simulide $out/bin
     pushd executables/SimulIDE_*
     ${
-      if lib.versionOlder versionNum "1.0.0" then
+      if stdenv.hostPlatform.isDarwin then
+        ''
+          mkdir -p $out/Applications
+          cp -r simulide.app $out/Applications
+        ''
+      else if lib.versionOlder versionNum "1.0.0" then
         ''
+          mkdir -p $out/share/simulide $out/bin
           cp -r share/simulide/* $out/share/simulide
           cp bin/simulide $out/bin/simulide
         ''
       else
         ''
+          mkdir -p $out/share/simulide $out/bin
           cp -r data examples $out/share/simulide
           cp simulide $out/bin/simulide
         ''
@@ -130,6 +150,16 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  # on darwin there are some binaries in the examples directory which
+  # accidentally get wrapped by wrapQtAppsHook so we do the wrapping manually instead
+  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/bin
+    wrapQtApp $out/Applications/simulide.app/Contents/MacOs/simulide
+    ln -s $out/Applications/simulide.app/Contents/MacOs/simulide $out/bin/simulide
+  '';
+
   meta = {
     description = "Simple real time electronic circuit simulator";
     longDescription = ''
@@ -144,6 +174,9 @@ stdenv.mkDerivation {
       carloscraveiro
       tomasajt
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
   };
 }
