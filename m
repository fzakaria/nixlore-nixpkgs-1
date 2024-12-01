From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vokoscreen-ng: move to by-name
Date: Sun, 01 Dec 2024 11:26:53 +0000
Message-ID: <360742.patch.683c2d8c99a9@nixpkgs.nixlore.dev>
In-Reply-To: <360742@nixpkgs.nixlore.dev>
References: <360742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360742/commits/683c2d8c99a928a98107547cf1069a90e680c758
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../video/vokoscreen-ng/default.nix           | 72 -------------------
 pkgs/by-name/vo/vokoscreen-ng/package.nix     | 67 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 67 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/applications/video/vokoscreen-ng/default.nix
 create mode 100644 pkgs/by-name/vo/vokoscreen-ng/package.nix

diff --git a/pkgs/applications/video/vokoscreen-ng/default.nix b/pkgs/applications/video/vokoscreen-ng/default.nix
deleted file mode 100644
index b63c2ddb3a9d..000000000000
--- a/pkgs/applications/video/vokoscreen-ng/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{ fetchFromGitHub
-, gst_all_1
-, gst-plugins-bad
-, gst-plugins-base
-, gst-plugins-good
-, gst-plugins-ugly
-, gstreamer
-, lib
-, libX11
-, pipewire
-, pkg-config
-, pulseaudio
-, qt6
-, stdenv
-, wayland
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vokoscreen-ng";
-  version = "4.3.0";
-
-  src = fetchFromGitHub {
-    owner = "vkohaupt";
-    repo = "vokoscreenNG";
-    rev = "refs/tags/${version}";
-    hash = "sha256-efgvq/jl/ecjtINy5BdqtYRp2gxEvOsMzQVyCZ3ig+Q=";
-  };
-
-  qmakeFlags = [ "src/vokoscreenNG.pro" ];
-
-  nativeBuildInputs = [ qt6.qttools pkg-config qt6.qmake qt6.wrapQtAppsHook ];
-  buildInputs = [
-    gst_all_1.gstreamer
-    libX11
-    pulseaudio
-    qt6.qtbase
-    qt6.qtmultimedia
-    wayland
-    pipewire
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-  ];
-
-  # TODO: translations don't get built by the qmake project
-  preBuild = ''
-    lrelease src/language/*.ts
-  '';
-
-  # upstream doesn't provide an install target
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 -t $out/bin vokoscreenNG
-    install -Dm644 -t $out/share/applications src/applications/vokoscreenNG.desktop
-    install -Dm644 -t $out/share/icons src/applications/vokoscreenNG.png
-
-    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "User friendly Open Source screencaster for Linux and Windows";
-    license = licenses.gpl2Plus;
-    homepage = "https://github.com/vkohaupt/vokoscreenNG";
-    maintainers = with maintainers; [ shamilton dietmarw ];
-    platforms = platforms.linux;
-    mainProgram = "vokoscreenNG";
-  };
-}
diff --git a/pkgs/by-name/vo/vokoscreen-ng/package.nix b/pkgs/by-name/vo/vokoscreen-ng/package.nix
new file mode 100644
index 000000000000..9b338fc10a41
--- /dev/null
+++ b/pkgs/by-name/vo/vokoscreen-ng/package.nix
@@ -0,0 +1,67 @@
+{ fetchFromGitHub
+, gst_all_1
+, lib
+, libX11
+, pipewire
+, pkg-config
+, pulseaudio
+, qt6
+, stdenv
+, wayland
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vokoscreen-ng";
+  version = "4.3.0";
+
+  src = fetchFromGitHub {
+    owner = "vkohaupt";
+    repo = "vokoscreenNG";
+    rev = "refs/tags/${version}";
+    hash = "sha256-efgvq/jl/ecjtINy5BdqtYRp2gxEvOsMzQVyCZ3ig+Q=";
+  };
+
+  qmakeFlags = [ "src/vokoscreenNG.pro" ];
+
+  nativeBuildInputs = [ qt6.qttools pkg-config qt6.qmake qt6.wrapQtAppsHook ];
+  buildInputs = [
+    gst_all_1.gstreamer
+    libX11
+    pulseaudio
+    qt6.qtbase
+    qt6.qtmultimedia
+    wayland
+    pipewire
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+  ];
+
+  # TODO: translations don't get built by the qmake project
+  preBuild = ''
+    lrelease src/language/*.ts
+  '';
+
+  # upstream doesn't provide an install target
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/bin vokoscreenNG
+    install -Dm644 -t $out/share/applications src/applications/vokoscreenNG.desktop
+    install -Dm644 -t $out/share/icons src/applications/vokoscreenNG.png
+
+    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "User friendly Open Source screencaster for Linux and Windows";
+    license = licenses.gpl2Plus;
+    homepage = "https://github.com/vkohaupt/vokoscreenNG";
+    maintainers = with maintainers; [ shamilton dietmarw ];
+    platforms = platforms.linux;
+    mainProgram = "vokoscreenNG";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74a5c473a4ba..4c4cec1dc19a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18636,10 +18636,6 @@ with pkgs;
     ffmpeg = ffmpeg-full;
   };
 
-  vokoscreen-ng = libsForQt5.callPackage ../applications/video/vokoscreen-ng {
-    inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly;
-  };
-
   wacomtablet = libsForQt5.callPackage ../tools/misc/wacomtablet { };
 
   wamr = darwin.apple_sdk_11_0.callPackage ../development/interpreters/wamr { };
