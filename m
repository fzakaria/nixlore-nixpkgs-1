From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gpu-viewer: move to pkgs/by-name
Date: Fri, 04 Oct 2024 22:05:52 +0000
Message-ID: <346529.patch.54d65fc8c1c1@nixpkgs.nixlore.dev>
In-Reply-To: <346529@nixpkgs.nixlore.dev>
References: <346529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346529/commits/54d65fc8c1c1d6b559a6511eaf9cc03582be266d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gpu-viewer/default.nix | 76 -------------------
 pkgs/by-name/gp/gpu-viewer/package.nix        | 76 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 76 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/applications/misc/gpu-viewer/default.nix
 create mode 100644 pkgs/by-name/gp/gpu-viewer/package.nix

diff --git a/pkgs/applications/misc/gpu-viewer/default.nix b/pkgs/applications/misc/gpu-viewer/default.nix
deleted file mode 100644
index 24255bccde19..000000000000
--- a/pkgs/applications/misc/gpu-viewer/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{ lib
-, fetchFromGitHub
-, pkg-config
-, meson
-, ninja
-, gtk4
-, libadwaita
-, python3Packages
-, gobject-introspection
-, vulkan-tools
-, python3
-, wrapGAppsHook4
-, gdk-pixbuf
-, lsb-release
-, mesa-demos
-, vdpauinfo
-, clinfo
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "gpu-viewer";
-  version = "3.04";
-
-  format = "other";
-
-  src = fetchFromGitHub {
-    owner = "arunsivaramanneo";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-+FDBHSVBTUHnhu2n7i9W1zIZe2wjY+OuFwQOJZojuzs=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    gobject-introspection
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gtk4
-    libadwaita
-    vulkan-tools
-    gdk-pixbuf
-  ];
-
-  pythonPath = with python3Packages; [
-    pygobject3
-    click
-  ];
-
-  # Prevent double wrapping
-  dontWrapGApps = true;
-
-  postFixup = ''
-    makeWrapper ${python3.interpreter} $out/bin/gpu-viewer \
-      --prefix PATH : "${lib.makeBinPath [ clinfo lsb-release mesa-demos vdpauinfo vulkan-tools ]}" \
-      --add-flags "$out/share/gpu-viewer/Files/GPUViewer.py" \
-      --prefix PYTHONPATH : "$PYTHONPATH" \
-      --chdir "$out/share/gpu-viewer/Files" \
-      ''${makeWrapperArgs[@]} \
-      ''${gappsWrapperArgs[@]}
-  '';
-
-
-  meta = with lib; {
-    homepage = "https://github.com/arunsivaramanneo/GPU-Viewer";
-    description = "Front-end to glxinfo, vulkaninfo, clinfo and es2_info";
-    changelog = "https://github.com/arunsivaramanneo/GPU-Viewer/releases/tag/v${version}";
-    maintainers = with maintainers; [ GaetanLepage ];
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    mainProgram = "gpu-viewer";
-  };
-}
diff --git a/pkgs/by-name/gp/gpu-viewer/package.nix b/pkgs/by-name/gp/gpu-viewer/package.nix
new file mode 100644
index 000000000000..24255bccde19
--- /dev/null
+++ b/pkgs/by-name/gp/gpu-viewer/package.nix
@@ -0,0 +1,76 @@
+{ lib
+, fetchFromGitHub
+, pkg-config
+, meson
+, ninja
+, gtk4
+, libadwaita
+, python3Packages
+, gobject-introspection
+, vulkan-tools
+, python3
+, wrapGAppsHook4
+, gdk-pixbuf
+, lsb-release
+, mesa-demos
+, vdpauinfo
+, clinfo
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "gpu-viewer";
+  version = "3.04";
+
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "arunsivaramanneo";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-+FDBHSVBTUHnhu2n7i9W1zIZe2wjY+OuFwQOJZojuzs=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    vulkan-tools
+    gdk-pixbuf
+  ];
+
+  pythonPath = with python3Packages; [
+    pygobject3
+    click
+  ];
+
+  # Prevent double wrapping
+  dontWrapGApps = true;
+
+  postFixup = ''
+    makeWrapper ${python3.interpreter} $out/bin/gpu-viewer \
+      --prefix PATH : "${lib.makeBinPath [ clinfo lsb-release mesa-demos vdpauinfo vulkan-tools ]}" \
+      --add-flags "$out/share/gpu-viewer/Files/GPUViewer.py" \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --chdir "$out/share/gpu-viewer/Files" \
+      ''${makeWrapperArgs[@]} \
+      ''${gappsWrapperArgs[@]}
+  '';
+
+
+  meta = with lib; {
+    homepage = "https://github.com/arunsivaramanneo/GPU-Viewer";
+    description = "Front-end to glxinfo, vulkaninfo, clinfo and es2_info";
+    changelog = "https://github.com/arunsivaramanneo/GPU-Viewer/releases/tag/v${version}";
+    maintainers = with maintainers; [ GaetanLepage ];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    mainProgram = "gpu-viewer";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eef9ab339bd0..a9510d347bcb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5170,8 +5170,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  gpu-viewer = callPackage ../applications/misc/gpu-viewer { };
-
   greg = callPackage ../applications/audio/greg {
     pythonPackages = python3Packages;
   };
