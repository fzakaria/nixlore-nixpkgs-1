From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obs-studio-plugins.obs-color-monitor: init at 0.8.2
Date: Tue, 03 Dec 2024 18:06:02 +0000
Message-ID: <361501.patch.f831bafd7313@nixpkgs.nixlore.dev>
In-Reply-To: <361501@nixpkgs.nixlore.dev>
References: <361501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361501/commits/f831bafd7313465bbd85a32a8a140f88b070f799
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  2 +
 .../obs-studio/plugins/obs-color-monitor.nix  | 43 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 1ae2ddc9724f..2eca00244349 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -18,6 +18,8 @@
 
   obs-backgroundremoval = callPackage ./obs-backgroundremoval { };
 
+  obs-color-monitor = qt6Packages.callPackage ./obs-color-monitor.nix { };
+
   obs-command-source = callPackage ./obs-command-source.nix { };
 
   obs-composite-blur = callPackage ./obs-composite-blur.nix { };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
new file mode 100644
index 000000000000..10156ce3af6c
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  qtbase,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-color-monitor";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "norihiro";
+    repo = "obs-color-monitor";
+    tag = finalAttrs.version;
+    hash = "sha256-cVMpmkcw8GzNGyd80g1oKmyiEYGMcRtWtDj9MC7RYf8=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    obs-studio
+    qtbase
+  ];
+
+  postInstall = ''
+    mkdir $out/lib $out/share
+    mv $out/obs-plugins/64bit $out/lib/obs-plugins
+    mv $out/data $out/share/obs
+    rm -rf $out/obs-plugins
+  '';
+
+  dontWrapQtApps = true;
+
+  meta = {
+    description = "Color Monitor plugin for OBS Studio";
+    homepage = "https://github.com/norihiro/obs-color-monitor";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ hlad ];
+  };
+})
