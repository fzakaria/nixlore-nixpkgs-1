From: "Martin Wimpress" <martin@wimpress.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-vnc: init at 0.6.1
Date: Tue, 20 May 2025 13:31:17 +0000
Message-ID: <409071.patch.b8c58d3003da@nixpkgs.nixlore.dev>
In-Reply-To: <409071@nixpkgs.nixlore.dev>
References: <409071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409071/commits/b8c58d3003da09a7ec2a13482297ba724417037c
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/default.nix      |  2 +
 .../video/obs-studio/plugins/obs-vnc.nix      | 45 +++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-vnc.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
index 8019aa4a8b3a..5cd0148fa9dd 100644
--- a/pkgs/applications/video/obs-studio/plugins/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/default.nix
@@ -84,6 +84,8 @@
     obs-vkcapture32 = pkgsi686Linux.obs-studio-plugins.obs-vkcapture;
   };
 
+  obs-vnc = callPackage ./obs-vnc.nix { };
+
   obs-websocket = qt6Packages.callPackage ./obs-websocket.nix { }; # Websocket 4.x compatibility for OBS Studio 28+
 
   obs-webkitgtk = callPackage ./obs-webkitgtk.nix { };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vnc.nix b/pkgs/applications/video/obs-studio/plugins/obs-vnc.nix
new file mode 100644
index 000000000000..b502735cf32f
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vnc.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  pkg-config,
+  libvncserver,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-vnc";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "norihiro";
+    repo = "obs-vnc";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-eTvKACeVFFw6DOFAiWaG/m14jYyzZc61e79S8oVWrCs=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    libvncserver
+    obs-studio
+  ];
+
+  postInstall = ''
+    mkdir $out/lib $out/share
+    mv $out/obs-plugins/64bit $out/lib/obs-plugins
+    rm -rf $out/obs-plugins
+    mv $out/data $out/share/obs
+  '';
+
+  meta = {
+    description = "VNC viewer integrated into OBS Studio as a source plugin";
+    homepage = "https://github.com/norihiro/obs-vnc";
+    maintainers = with lib.maintainers; [ flexiondotorg ];
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+  };
+})
