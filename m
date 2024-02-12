From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcloud: 1.14.3 -> 1.14.4
Date: Mon, 12 Feb 2024 09:53:26 +0000
Message-ID: <288257.patch.09c04aed8a6a@nixpkgs.nixlore.dev>
In-Reply-To: <288257@nixpkgs.nixlore.dev>
References: <288257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288257/commits/09c04aed8a6aba03672b03ff4860f216361fb0e5
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/pcloud/default.nix             | 126 ------------------
 pkgs/by-name/pc/pcloud/package.nix            | 126 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 126 insertions(+), 128 deletions(-)
 delete mode 100644 pkgs/applications/networking/pcloud/default.nix
 create mode 100644 pkgs/by-name/pc/pcloud/package.nix

diff --git a/pkgs/applications/networking/pcloud/default.nix b/pkgs/applications/networking/pcloud/default.nix
deleted file mode 100644
index adb5a70647dc..000000000000
--- a/pkgs/applications/networking/pcloud/default.nix
+++ /dev/null
@@ -1,126 +0,0 @@
-# Even though pCloud Drive is redistributed as a plug-n-play AppImage, it
-# requires a little bit more love because of the way Nix launches those types
-# of applications.
-#
-# What Nix does, simplifying a bit, is that it extracts an AppImage and starts
-# it via buildFHSEnv - this is totally fine for majority of apps, but makes
-# it by-design *impossible* to launch SUID wrappers [^1]; in case of pCloud,
-# it's fusermount.
-# (so pCloud starts, but silently fails to mount the FUSE drive.)
-#
-# To overcome this issue, we're manually extracting the AppImage and then treat
-# it as if it was a regular, good-ol' application requiring some standard path
-# fixes.
-#
-# ^1 https://github.com/NixOS/nixpkgs/issues/69338
-
-{
-  # Build dependencies
-  appimageTools
-, autoPatchelfHook
-, fetchzip
-, lib
-, stdenv
-
-  # Runtime dependencies;
-  # A few additional ones (e.g. Node) are already shipped together with the
-  # AppImage, so we don't have to duplicate them here.
-, alsa-lib
-, dbus-glib
-, fuse
-, gsettings-desktop-schemas
-, gtk3
-, libdbusmenu-gtk2
-, libXdamage
-, nss
-, udev
-}:
-
-let
-  pname = "pcloud";
-  version = "1.14.3";
-  code = "XZ7IM70ZtWFon9pgEbk4XuvzJsTduQUyGFwV";
-
-  # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
-  src = fetchzip {
-    url = "https://api.pcloud.com/getpubzip?code=${code}&filename=${pname}-${version}.zip";
-    hash = "sha256-huv1XXghWwh/oTtOsukffZP3nnHS2K5VcsuVs6CjFYc=";
-  };
-
-  appimageContents = appimageTools.extractType2 {
-    name = "${pname}-${version}";
-    src = "${src}/pcloud";
-  };
-
-in
-stdenv.mkDerivation {
-  inherit pname version;
-
-  src = appimageContents;
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    dbus-glib
-    fuse
-    gtk3
-    libdbusmenu-gtk2
-    libXdamage
-    nss
-    udev
-  ];
-
-  installPhase = ''
-    mkdir "$out"
-    cp -ar . "$out/app"
-    cd "$out"
-
-    # Remove the AppImage runner, since users are not supposed to use it; the
-    # actual entry point is the `pcloud` binary
-    rm app/AppRun
-
-    # Adjust directory structure, so that the `.desktop` etc. files are
-    # properly detected
-    mkdir bin
-    mv app/usr/share .
-    mv app/usr/lib .
-
-    # Adjust the `.desktop` file
-    mkdir share/applications
-
-    substitute \
-      app/pcloud.desktop \
-      share/applications/pcloud.desktop \
-      --replace 'Name=pcloud' 'Name=pCloud' \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-
-    # Build the main executable
-    cat > bin/pcloud <<EOF
-    #! $SHELL -e
-
-    # This is required for the file picker dialog - otherwise pcloud just
-    # crashes
-    export XDG_DATA_DIRS="${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS"
-
-    exec "$out/app/pcloud"
-    EOF
-
-    chmod +x bin/pcloud
-  '';
-
-  meta = with lib; {
-    description = "Secure and simple to use cloud storage for your files; pCloud Drive, Electron Edition";
-    homepage = "https://www.pcloud.com/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    maintainers = with maintainers; [ patryk27 ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "pcloud";
-  };
-}
diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
new file mode 100644
index 000000000000..2b54eaac6051
--- /dev/null
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -0,0 +1,126 @@
+# Even though pCloud Drive is redistributed as a plug-n-play AppImage, it
+# requires a little bit more love because of the way Nix launches those types
+# of applications.
+#
+# What Nix does, simplifying a bit, is that it extracts an AppImage and starts
+# it via buildFHSEnv - this is totally fine for majority of apps, but makes
+# it by-design *impossible* to launch SUID wrappers [^1]; in case of pCloud,
+# it's fusermount.
+# (so pCloud starts, but silently fails to mount the FUSE drive.)
+#
+# To overcome this issue, we're manually extracting the AppImage and then treat
+# it as if it was a regular, good-ol' application requiring some standard path
+# fixes.
+#
+# ^1 https://github.com/NixOS/nixpkgs/issues/69338
+
+{
+  # Build dependencies
+  appimageTools
+, autoPatchelfHook
+, fetchzip
+, lib
+, stdenv
+
+  # Runtime dependencies;
+  # A few additional ones (e.g. Node) are already shipped together with the
+  # AppImage, so we don't have to duplicate them here.
+, alsa-lib
+, dbus-glib
+, fuse
+, gsettings-desktop-schemas
+, gtk3
+, libdbusmenu-gtk2
+, libXdamage
+, nss
+, udev
+}:
+
+let
+  pname = "pcloud";
+  version = "1.14.4";
+  code = "XZDh750ZBgJa45xqQ8H1ztdMFX2wVhOCTOFk";
+
+  # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
+  src = fetchzip {
+    url = "https://api.pcloud.com/getpubzip?code=${code}&filename=${pname}-${version}.zip";
+    hash = "sha256-1KF3tF62lkT6tfeP/dMaZITXp4Vyegp3lFYdLJ49OR8=";
+  };
+
+  appimageContents = appimageTools.extractType2 {
+    name = "${pname}-${version}";
+    src = "${src}/pcloud";
+  };
+
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = appimageContents;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    dbus-glib
+    fuse
+    gtk3
+    libdbusmenu-gtk2
+    libXdamage
+    nss
+    udev
+  ];
+
+  installPhase = ''
+    mkdir "$out"
+    cp -ar . "$out/app"
+    cd "$out"
+
+    # Remove the AppImage runner, since users are not supposed to use it; the
+    # actual entry point is the `pcloud` binary
+    rm app/AppRun
+
+    # Adjust directory structure, so that the `.desktop` etc. files are
+    # properly detected
+    mkdir bin
+    mv app/usr/share .
+    mv app/usr/lib .
+
+    # Adjust the `.desktop` file
+    mkdir share/applications
+
+    substitute \
+      app/pcloud.desktop \
+      share/applications/pcloud.desktop \
+      --replace 'Name=pcloud' 'Name=pCloud' \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+
+    # Build the main executable
+    cat > bin/pcloud <<EOF
+    #! $SHELL -e
+
+    # This is required for the file picker dialog - otherwise pcloud just
+    # crashes
+    export XDG_DATA_DIRS="${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS"
+
+    exec "$out/app/pcloud"
+    EOF
+
+    chmod +x bin/pcloud
+  '';
+
+  meta = with lib; {
+    description = "Secure and simple to use cloud storage for your files; pCloud Drive, Electron Edition";
+    homepage = "https://www.pcloud.com/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ patryk27 ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "pcloud";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd999726c4d5..d0c2ee4b059a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34428,8 +34428,6 @@ with pkgs;
 
   pbrt = callPackage ../applications/graphics/pbrt { };
 
-  pcloud = callPackage ../applications/networking/pcloud { };
-
   jpsxdec = callPackage ../tools/games/jpsxdec { };
 
   pdfslicer = callPackage ../applications/misc/pdfslicer { };
