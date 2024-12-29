From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] cobang: move to by-name
Date: Sun, 29 Dec 2024 19:12:58 +0000
Message-ID: <369214.patch.a1171ab131f3@nixpkgs.nixlore.dev>
In-Reply-To: <369214@nixpkgs.nixlore.dev>
References: <369214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369214/commits/a1171ab131f324451a1bf038500198b2e970c332
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 904070f0ada9a3a89d7e18ce0a71c86abefa82ef)
---
 pkgs/applications/misc/cobang/default.nix | 104 ----------------------
 pkgs/by-name/co/cobang/package.nix        | 103 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   4 -
 3 files changed, 103 insertions(+), 108 deletions(-)
 delete mode 100644 pkgs/applications/misc/cobang/default.nix
 create mode 100644 pkgs/by-name/co/cobang/package.nix

diff --git a/pkgs/applications/misc/cobang/default.nix b/pkgs/applications/misc/cobang/default.nix
deleted file mode 100644
index e20bf9b818ad..000000000000
--- a/pkgs/applications/misc/cobang/default.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{ lib
-, buildPythonApplication
-, fetchFromGitHub
-, brotlicffi
-, gst-python
-, kiss-headers
-, logbook
-, pillow
-, pygobject3
-, python-zbar
-, requests
-, single-version
-, gobject-introspection
-, gst-plugins-good
-, gtk3
-, libhandy
-, librsvg
-, networkmanager
-, setuptools
-, python
-, pytestCheckHook
-, wrapGAppsHook3
-}:
-
-buildPythonApplication rec {
-  pname = "cobang";
-  version = "0.14.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "hongquan";
-    repo = "CoBang";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-/8JtDoXFQGlM7tlwKd+WRIKpnKCD6OnMmbvElg7LbzU=";
-  };
-
-  postPatch = ''
-    # Fixes "Multiple top-level packages discovered in a flat-layout"
-    sed -i '$ a\[tool.setuptools]' pyproject.toml
-    sed -i '$ a\packages = ["cobang"]' pyproject.toml
-  '';
-
-  nativeBuildInputs = [
-    # Needed to recognize gobject namespaces
-    gobject-introspection
-    wrapGAppsHook3
-    setuptools
-  ];
-
-  buildInputs = [
-    # Requires v4l2src
-    gst-plugins-good
-    # For gobject namespaces
-    libhandy
-    networkmanager
-  ];
-
-  propagatedBuildInputs = [
-    brotlicffi
-    kiss-headers
-    logbook
-    pillow
-    requests
-    single-version
-    # Unlisted dependencies
-    pygobject3
-    python-zbar
-    # Needed as a gobject namespace and to fix 'Caps' object is not subscriptable
-    gst-python
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  # Wrapping this manually for SVG recognition
-  dontWrapGApps = true;
-
-  postInstall = ''
-    # Needed by the application
-    cp -R data $out/${python.sitePackages}/
-
-    # Icons and applications
-    install -Dm 644 $out/${python.sitePackages}/data/vn.hoabinh.quan.CoBang.svg -t $out/share/pixmaps/
-    install -Dm 644 $out/${python.sitePackages}/data/vn.hoabinh.quan.CoBang.desktop.in -t $out/share/applications/
-    mv $out/${python.sitePackages}/data/vn.hoabinh.quan.CoBang.desktop{.in,}
-  '';
-
-  preFixup = ''
-    wrapProgram $out/bin/cobang \
-      ''${gappsWrapperArgs[@]} \
-      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
-      --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
-  '';
-
-  meta = with lib; {
-    description = "QR code scanner desktop app for Linux";
-    homepage = "https://github.com/hongquan/CoBang";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ aleksana dvaerum ];
-    mainProgram = "cobang";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
new file mode 100644
index 000000000000..4d2cf6e40c34
--- /dev/null
+++ b/pkgs/by-name/co/cobang/package.nix
@@ -0,0 +1,103 @@
+{ lib
+, buildPythonApplication
+, fetchFromGitHub
+, brotlicffi
+, gst-python
+, kiss-headers
+, logbook
+, pillow
+, pygobject3
+, python-zbar
+, requests
+, single-version
+, gobject-introspection
+, gtk3
+, libhandy
+, librsvg
+, networkmanager
+, setuptools
+, python
+, pytestCheckHook
+, wrapGAppsHook3
+}:
+
+buildPythonApplication rec {
+  pname = "cobang";
+  version = "0.14.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hongquan";
+    repo = "CoBang";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/8JtDoXFQGlM7tlwKd+WRIKpnKCD6OnMmbvElg7LbzU=";
+  };
+
+  postPatch = ''
+    # Fixes "Multiple top-level packages discovered in a flat-layout"
+    sed -i '$ a\[tool.setuptools]' pyproject.toml
+    sed -i '$ a\packages = ["cobang"]' pyproject.toml
+  '';
+
+  nativeBuildInputs = [
+    # Needed to recognize gobject namespaces
+    gobject-introspection
+    wrapGAppsHook3
+    setuptools
+  ];
+
+  buildInputs = [
+    # Requires v4l2src
+   (gst_all_1.gst-plugins-good.override { gtkSupport = true; });
+    # For gobject namespaces
+    libhandy
+    networkmanager
+  ];
+
+  propagatedBuildInputs = [
+    brotlicffi
+    kiss-headers
+    logbook
+    pillow
+    requests
+    single-version
+    # Unlisted dependencies
+    pygobject3
+    python-zbar
+    # Needed as a gobject namespace and to fix 'Caps' object is not subscriptable
+    gst-python
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Wrapping this manually for SVG recognition
+  dontWrapGApps = true;
+
+  postInstall = ''
+    # Needed by the application
+    cp -R data $out/${python.sitePackages}/
+
+    # Icons and applications
+    install -Dm 644 $out/${python.sitePackages}/data/vn.hoabinh.quan.CoBang.svg -t $out/share/pixmaps/
+    install -Dm 644 $out/${python.sitePackages}/data/vn.hoabinh.quan.CoBang.desktop.in -t $out/share/applications/
+    mv $out/${python.sitePackages}/data/vn.hoabinh.quan.CoBang.desktop{.in,}
+  '';
+
+  preFixup = ''
+    wrapProgram $out/bin/cobang \
+      ''${gappsWrapperArgs[@]} \
+      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
+      --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
+  '';
+
+  meta = with lib; {
+    description = "QR code scanner desktop app for Linux";
+    homepage = "https://github.com/hongquan/CoBang";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ aleksana dvaerum ];
+    mainProgram = "cobang";
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ac3e35513f5..1cb0ad2c126d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3071,10 +3071,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
-  cobang = python311Packages.callPackage ../applications/misc/cobang {
-    gst-plugins-good = gst_all_1.gst-plugins-good.override { gtkSupport = true; };
-  };
-
   cocoapods = callPackage ../development/tools/cocoapods { };
 
   cocoapods-beta = lowPrio (callPackage ../development/tools/cocoapods { beta = true; });
