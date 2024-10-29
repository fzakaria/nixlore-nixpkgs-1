From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] geis: move to by-name
Date: Tue, 29 Oct 2024 12:10:47 +0000
Message-ID: <352096.patch.53f7b857611a@nixpkgs.nixlore.dev>
In-Reply-To: <352096@nixpkgs.nixlore.dev>
References: <352096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352096/commits/53f7b857611a7ab2931d1cabb4ed68ef3106e67a
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geis/package.nix            | 56 +++++++++++++++++++++
 pkgs/development/libraries/geis/default.nix | 56 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/ge/geis/package.nix
 delete mode 100644 pkgs/development/libraries/geis/default.nix

diff --git a/pkgs/by-name/ge/geis/package.nix b/pkgs/by-name/ge/geis/package.nix
new file mode 100644
index 000000000000..17266481b27a
--- /dev/null
+++ b/pkgs/by-name/ge/geis/package.nix
@@ -0,0 +1,56 @@
+{ lib, stdenv, fetchurl
+, pkg-config
+, python3Packages
+, wrapGAppsHook3
+, atk
+, dbus
+, evemu
+, frame
+, gdk-pixbuf
+, gobject-introspection
+, grail
+, gtk3
+, xorg
+, pango
+, xorgserver
+}:
+
+
+stdenv.mkDerivation rec {
+  pname = "geis";
+  version = "2.2.17";
+
+  src = fetchurl {
+    url = "https://launchpad.net/geis/trunk/${version}/+download/${pname}-${version}.tar.xz";
+    sha256 = "1svhbjibm448ybq6gnjjzj0ak42srhihssafj0w402aj71lgaq4a";
+  };
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=misleading-indentation -Wno-error=pointer-compare";
+
+  hardeningDisable = [ "format" ];
+
+  pythonPath = with python3Packages;
+    [ pygobject3  ];
+
+  nativeBuildInputs = [ pkg-config wrapGAppsHook3 python3Packages.wrapPython gobject-introspection ];
+  buildInputs = [ atk dbus evemu frame gdk-pixbuf grail
+    gtk3 xorg.libX11 xorg.libXext xorg.libXi xorg.libXtst pango python3Packages.python xorgserver
+  ];
+
+  patchPhase = ''
+    substituteInPlace python/geis/geis_v2.py --replace \
+      "ctypes.util.find_library(\"geis\")" "'$out/lib/libgeis.so'"
+  '';
+
+  preFixup = ''
+    buildPythonPath "$out $pythonPath"
+    gappsWrapperArgs+=(--set PYTHONPATH "$program_PYTHONPATH")
+  '';
+
+  meta = with lib; {
+    description = "Library for input gesture recognition";
+    homepage = "https://launchpad.net/geis";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/geis/default.nix b/pkgs/development/libraries/geis/default.nix
deleted file mode 100644
index 17266481b27a..000000000000
--- a/pkgs/development/libraries/geis/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib, stdenv, fetchurl
-, pkg-config
-, python3Packages
-, wrapGAppsHook3
-, atk
-, dbus
-, evemu
-, frame
-, gdk-pixbuf
-, gobject-introspection
-, grail
-, gtk3
-, xorg
-, pango
-, xorgserver
-}:
-
-
-stdenv.mkDerivation rec {
-  pname = "geis";
-  version = "2.2.17";
-
-  src = fetchurl {
-    url = "https://launchpad.net/geis/trunk/${version}/+download/${pname}-${version}.tar.xz";
-    sha256 = "1svhbjibm448ybq6gnjjzj0ak42srhihssafj0w402aj71lgaq4a";
-  };
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=misleading-indentation -Wno-error=pointer-compare";
-
-  hardeningDisable = [ "format" ];
-
-  pythonPath = with python3Packages;
-    [ pygobject3  ];
-
-  nativeBuildInputs = [ pkg-config wrapGAppsHook3 python3Packages.wrapPython gobject-introspection ];
-  buildInputs = [ atk dbus evemu frame gdk-pixbuf grail
-    gtk3 xorg.libX11 xorg.libXext xorg.libXi xorg.libXtst pango python3Packages.python xorgserver
-  ];
-
-  patchPhase = ''
-    substituteInPlace python/geis/geis_v2.py --replace \
-      "ctypes.util.find_library(\"geis\")" "'$out/lib/libgeis.so'"
-  '';
-
-  preFixup = ''
-    buildPythonPath "$out $pythonPath"
-    gappsWrapperArgs+=(--set PYTHONPATH "$program_PYTHONPATH")
-  '';
-
-  meta = with lib; {
-    description = "Library for input gesture recognition";
-    homepage = "https://launchpad.net/geis";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 766fadbf0619..86425fe9a01a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17557,8 +17557,6 @@ with pkgs;
 
   flexcpp = callPackage ../development/tools/parsing/flexc++ { };
 
-  geis = callPackage ../development/libraries/geis { };
-
   gi-docgen = callPackage ../development/tools/documentation/gi-docgen { };
 
   git2-cpp = callPackage ../development/libraries/git2-cpp { };
