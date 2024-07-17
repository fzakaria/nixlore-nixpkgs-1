From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wkhtmltopdf: resolve wkhtmltopdf-bin alias
Date: Wed, 17 Jul 2024 11:19:42 +0000
Message-ID: <327890.patch.c9c125dcaf3e@nixpkgs.nixlore.dev>
In-Reply-To: <327890@nixpkgs.nixlore.dev>
References: <327890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327890/commits/c9c125dcaf3ea5f7184d004f023f499b14ae384b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/wkhtmltopdf-bin/default.nix      | 113 ------------------
 pkgs/tools/graphics/wkhtmltopdf/default.nix   | 113 ++++++++++++++++++
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   3 +-
 4 files changed, 115 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
 create mode 100644 pkgs/tools/graphics/wkhtmltopdf/default.nix

diff --git a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
deleted file mode 100644
index f63022a9a7c2..000000000000
--- a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{ lib
-, autoPatchelfHook
-, cpio
-, freetype
-, zlib
-, openssl
-, fetchurl
-, dpkg
-, gcc-unwrapped
-, libjpeg
-, libpng
-, fontconfig
-, stdenv
-, xar
-, xorg
-}:
-
-let
-  darwinAttrs = rec {
-    version = "0.12.6-2";
-    src = fetchurl {
-      url = "https://github.com/wkhtmltopdf/packaging/releases/download/${version}/wkhtmltox-${version}.macos-cocoa.pkg";
-      sha256 = "sha256-gaZrd7UI/t6NvKpnEnIDdIN2Vos2c6F/ZhG21R6YlPg=";
-    };
-
-    nativeBuildInputs = [ xar cpio ];
-
-    unpackPhase = ''
-      xar -xf $src
-      zcat Payload | cpio -i
-      tar -xf usr/local/share/wkhtmltox-installer/wkhtmltox.tar.gz
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out
-      cp -r bin include lib share $out/
-      runHook postInstall
-    '';
-  };
-
-  linuxAttrs = rec {
-    version = "0.12.6.1-3";
-    src = fetchurl {
-      url = "https://github.com/wkhtmltopdf/packaging/releases/download/${version}/wkhtmltox_${version}.bookworm_amd64.deb";
-      hash = "sha256-mLoNFXtQ028jvQ3t9MCqKMewxQ/NzcVKpba7uoGjlB0=";
-    };
-
-    nativeBuildInputs = [ dpkg autoPatchelfHook ];
-
-    buildInputs = [
-      xorg.libXext
-      xorg.libXrender
-
-      freetype
-      openssl
-      zlib
-
-      (lib.getLib fontconfig)
-      (lib.getLib gcc-unwrapped)
-      (lib.getLib libjpeg)
-      (lib.getLib libpng)
-    ];
-
-    unpackPhase = ''
-      runHook preUnpack
-
-      mkdir pkg
-      dpkg-deb -x $src pkg
-
-      runHook postUnpack
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      cp -r pkg/usr/local $out
-
-      runHook postInstall
-    '';
-  };
-in
-stdenv.mkDerivation ({
-  pname = "wkhtmltopdf-bin";
-
-  dontStrip = true;
-
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    $out/bin/wkhtmltopdf --version
-  '';
-
-  meta = with lib; {
-    homepage = "https://wkhtmltopdf.org/";
-    description =
-      "Tools for rendering web pages to PDF or images (binary package)";
-    longDescription = ''
-      wkhtmltopdf and wkhtmltoimage are open source (LGPL) command line tools
-      to render HTML into PDF and various image formats using the QT Webkit
-      rendering engine. These run entirely "headless" and do not require a
-      display or display service.
-
-      There is also a C library, if you're into that kind of thing.
-    '';
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ nbr kalbasit ];
-    platforms = [ "x86_64-darwin" "x86_64-linux" ];
-  };
-}
-// lib.optionalAttrs (stdenv.hostPlatform.isDarwin) darwinAttrs
-// lib.optionalAttrs (stdenv.hostPlatform.isLinux) linuxAttrs
-)
diff --git a/pkgs/tools/graphics/wkhtmltopdf/default.nix b/pkgs/tools/graphics/wkhtmltopdf/default.nix
new file mode 100644
index 000000000000..36c220557cdc
--- /dev/null
+++ b/pkgs/tools/graphics/wkhtmltopdf/default.nix
@@ -0,0 +1,113 @@
+{ lib
+, autoPatchelfHook
+, cpio
+, freetype
+, zlib
+, openssl
+, fetchurl
+, dpkg
+, gcc-unwrapped
+, libjpeg
+, libpng
+, fontconfig
+, stdenv
+, xar
+, xorg
+}:
+
+let
+  darwinAttrs = rec {
+    version = "0.12.6-2";
+    src = fetchurl {
+      url = "https://github.com/wkhtmltopdf/packaging/releases/download/${version}/wkhtmltox-${version}.macos-cocoa.pkg";
+      sha256 = "sha256-gaZrd7UI/t6NvKpnEnIDdIN2Vos2c6F/ZhG21R6YlPg=";
+    };
+
+    nativeBuildInputs = [ xar cpio ];
+
+    unpackPhase = ''
+      xar -xf $src
+      zcat Payload | cpio -i
+      tar -xf usr/local/share/wkhtmltox-installer/wkhtmltox.tar.gz
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r bin include lib share $out/
+      runHook postInstall
+    '';
+  };
+
+  linuxAttrs = rec {
+    version = "0.12.6.1-3";
+    src = fetchurl {
+      url = "https://github.com/wkhtmltopdf/packaging/releases/download/${version}/wkhtmltox_${version}.bookworm_amd64.deb";
+      hash = "sha256-mLoNFXtQ028jvQ3t9MCqKMewxQ/NzcVKpba7uoGjlB0=";
+    };
+
+    nativeBuildInputs = [ dpkg autoPatchelfHook ];
+
+    buildInputs = [
+      xorg.libXext
+      xorg.libXrender
+
+      freetype
+      openssl
+      zlib
+
+      (lib.getLib fontconfig)
+      (lib.getLib gcc-unwrapped)
+      (lib.getLib libjpeg)
+      (lib.getLib libpng)
+    ];
+
+    unpackPhase = ''
+      runHook preUnpack
+
+      mkdir pkg
+      dpkg-deb -x $src pkg
+
+      runHook postUnpack
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r pkg/usr/local $out
+
+      runHook postInstall
+    '';
+  };
+in
+stdenv.mkDerivation ({
+  pname = "wkhtmltopdf";
+
+  dontStrip = true;
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    $out/bin/wkhtmltopdf --version
+  '';
+
+  meta = with lib; {
+    homepage = "https://wkhtmltopdf.org/";
+    description =
+      "Tools for rendering web pages to PDF or images (binary package)";
+    longDescription = ''
+      wkhtmltopdf and wkhtmltoimage are open source (LGPL) command line tools
+      to render HTML into PDF and various image formats using the QT Webkit
+      rendering engine. These run entirely "headless" and do not require a
+      display or display service.
+
+      There is also a C library, if you're into that kind of thing.
+    '';
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ nbr kalbasit ];
+    platforms = [ "x86_64-darwin" "x86_64-linux" ];
+  };
+}
+// lib.optionalAttrs (stdenv.hostPlatform.isDarwin) darwinAttrs
+// lib.optionalAttrs (stdenv.hostPlatform.isLinux) linuxAttrs
+)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c8d3d9f3112a..43043656b594 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1476,6 +1476,7 @@ mapAliases ({
   win-qemu = throw "'win-qemu' has been replaced by 'virtio-win'"; # Added 2023-08-16
   win-virtio = virtio-win; # Added 2023-10-17
   win-signed-gplpv-drivers = throw "win-signed-gplpv-drivers has been removed from nixpkgs, as it's unmaintained: https://help.univention.com/t/installing-signed-gplpv-drivers/21828"; # Added 2023-08-17
+  wkhtmltopdf-bin = wkhtmltopdf; # Added 2024-07-17
   wlroots_0_14 = throw "'wlroots_0_14' has been removed in favor of newer versions"; # Added 2023-07-29
   wlroots_0_15 = throw "'wlroots_0_15' has been removed in favor of newer versions"; # Added 2024-03-28
   wordpress6_1 = throw "'wordpress6_1' has been removed in favor of the latest version"; # Added 2023-10-10
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8140fa21b1e..bb632fbdc7e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14434,8 +14434,7 @@ with pkgs;
 
   wireguard-go = callPackage ../tools/networking/wireguard-go { };
 
-  wkhtmltopdf-bin = callPackage ../tools/graphics/wkhtmltopdf-bin { };
-  wkhtmltopdf = wkhtmltopdf-bin;
+  wkhtmltopdf = callPackage ../tools/graphics/wkhtmltopdf { };
 
   wml = callPackage ../development/web/wml { };
 
