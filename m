From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpu-screen-recorder: unstable-2024-07-05 -> 4.1.2
Date: Sun, 18 Aug 2024 08:38:49 +0000
Message-ID: <335546.patch.f344f9fafadf@nixpkgs.nixlore.dev>
In-Reply-To: <335546@nixpkgs.nixlore.dev>
References: <335546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335546/commits/f344f9fafadf1c0e123132ff41b1e121654d150e
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/programs/gpu-screen-recorder.nix  |  2 ++
 ...t-install-files-using-absolute-paths.patch | 34 +++++++++++++++++++
 ...stemd-unit-files-using-absolute-path.patch | 25 --------------
 .../video/gpu-screen-recorder/default.nix     | 12 ++++---
 .../gpu-screen-recorder-gtk.nix               |  6 ++--
 5 files changed, 47 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/applications/video/gpu-screen-recorder/0001-Don-t-install-files-using-absolute-paths.patch
 delete mode 100644 pkgs/applications/video/gpu-screen-recorder/0001-Don-t-install-systemd-unit-files-using-absolute-path.patch

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 39d0e2545241..23905aa5f0d7 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -34,6 +34,8 @@ in {
       capabilities = "cap_sys_nice+ep";
       source = "${package}/bin/gpu-screen-recorder";
     };
+
+    environment.etc."modprobe.d/gsr-nvidia.conf".source = "${package}/lib/modprobe.d/gsr-nvidia.conf";
   };
 
   meta.maintainers = with lib.maintainers; [ timschumi ];
diff --git a/pkgs/applications/video/gpu-screen-recorder/0001-Don-t-install-files-using-absolute-paths.patch b/pkgs/applications/video/gpu-screen-recorder/0001-Don-t-install-files-using-absolute-paths.patch
new file mode 100644
index 000000000000..73069e904c40
--- /dev/null
+++ b/pkgs/applications/video/gpu-screen-recorder/0001-Don-t-install-files-using-absolute-paths.patch
@@ -0,0 +1,34 @@
+From 884edb24a7b1b5c9e1614f042ff2c66bed1b5cbc Mon Sep 17 00:00:00 2001
+From: Tim Schumacher <timschumi@gmx.de>
+Date: Thu, 4 Jul 2024 16:26:36 +0200
+Subject: [PATCH] Don't install files using absolute paths
+
+Also, move gsr-nvidia.conf to /lib/modprobe.d, which is the intended
+location for installed packages.
+---
+ meson.build | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/meson.build b/meson.build
+index f1c93da..dcf1313 100644
+--- a/meson.build
++++ b/meson.build
+@@ -72,7 +72,7 @@ executable('gsr-kms-server', 'kms/server/kms_server.c', dependencies : dependenc
+ executable('gpu-screen-recorder', src, dependencies : dep, install : true)
+ 
+ if get_option('systemd') == true
+-    install_data(files('extra/gpu-screen-recorder.service'), install_dir : '/usr/lib/systemd/user')
++    install_data(files('extra/gpu-screen-recorder.service'), install_dir : 'lib/systemd/user')
+ endif
+ 
+ if get_option('capabilities') == true
+@@ -80,5 +80,5 @@ if get_option('capabilities') == true
+ endif
+ 
+ if get_option('nvidia_suspend_fix') == true
+-    install_data(files('extra/gsr-nvidia.conf'), install_dir : '/etc/modprobe.d')
++    install_data(files('extra/gsr-nvidia.conf'), install_dir : 'lib/modprobe.d')
+ endif
+-- 
+2.45.2
+
diff --git a/pkgs/applications/video/gpu-screen-recorder/0001-Don-t-install-systemd-unit-files-using-absolute-path.patch b/pkgs/applications/video/gpu-screen-recorder/0001-Don-t-install-systemd-unit-files-using-absolute-path.patch
deleted file mode 100644
index 1403d59b86ba..000000000000
--- a/pkgs/applications/video/gpu-screen-recorder/0001-Don-t-install-systemd-unit-files-using-absolute-path.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From cd8c6561079ee4c53b4bed390edd75a730ac685d Mon Sep 17 00:00:00 2001
-From: Tim Schumacher <timschumi@gmx.de>
-Date: Thu, 4 Jul 2024 16:26:36 +0200
-Subject: [PATCH] Don't install systemd unit files using absolute paths
-
----
- meson.build | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/meson.build b/meson.build
-index a188f16..7807abe 100644
---- a/meson.build
-+++ b/meson.build
-@@ -54,7 +54,7 @@ executable('gsr-kms-server', 'kms/server/kms_server.c', dependencies : dependenc
- executable('gpu-screen-recorder', src, dependencies : dep, install : true)
- 
- if get_option('systemd') == true
--    install_data(files('extra/gpu-screen-recorder.service'), install_dir : '/usr/lib/systemd/user')
-+    install_data(files('extra/gpu-screen-recorder.service'), install_dir : 'lib/systemd/user')
- endif
- 
- if get_option('capabilities') == true
--- 
-2.45.1
-
diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
index 663d82640247..fe03eb7fccc0 100644
--- a/pkgs/applications/video/gpu-screen-recorder/default.nix
+++ b/pkgs/applications/video/gpu-screen-recorder/default.nix
@@ -8,6 +8,7 @@
   pkg-config,
   libXcomposite,
   libpulseaudio,
+  dbus,
   ffmpeg,
   wayland,
   libdrm,
@@ -17,18 +18,19 @@
   libXi,
   libXrandr,
   libXfixes,
+  pipewire,
   wrapperDir ? "/run/wrappers/bin",
 }:
 
 stdenv.mkDerivation {
   pname = "gpu-screen-recorder";
-  version = "unstable-2024-07-05";
+  version = "4.1.2";
 
   # Snapshot tarballs use the following versioning format:
   # printf "r%s.%s\n" "$(git rev-list --count HEAD)" "$(git rev-parse --short HEAD)"
   src = fetchurl {
-    url = "https://dec05eba.com/snapshot/gpu-screen-recorder.git.r641.48cd80f.tar.gz";
-    hash = "sha256-hIEK8EYIxQTTiFePPZf4V0nsxqxkfcDeOG9GK9whn+0=";
+    url = "https://dec05eba.com/snapshot/gpu-screen-recorder.git.r730.81e0b1c.tar.gz";
+    hash = "sha256-x4EBMSMMg5sMTCdVsGTF9Op8Lb9qwdE5RbkwVJEhvcA=";
   };
   sourceRoot = ".";
 
@@ -42,6 +44,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libXcomposite
     libpulseaudio
+    dbus
     ffmpeg
     wayland
     libdrm
@@ -50,9 +53,10 @@ stdenv.mkDerivation {
     libXi
     libXrandr
     libXfixes
+    pipewire
   ];
 
-  patches = [ ./0001-Don-t-install-systemd-unit-files-using-absolute-path.patch ];
+  patches = [ ./0001-Don-t-install-files-using-absolute-paths.patch ];
 
   mesonFlags = [
     "-Dsystemd=true"
diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
index b0c19e80a0be..2a3455de0a99 100644
--- a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
+++ b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation {
   pname = "gpu-screen-recorder-gtk";
-  version = "unstable-2024-07-05";
+  version = "4.1.2";
 
   # Snapshot tarballs use the following versioning format:
   # printf "r%s.%s\n" "$(git rev-list --count HEAD)" "$(git rev-parse --short HEAD)"
   src = fetchurl {
-    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.r311.c611c51.tar.gz";
-    hash = "sha256-86EdmeZ2dlffSfJOrTVGPtYyL3j6DmCQIALX2rpeS1Y=";
+    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-gtk.git.r363.ada871c.tar.gz";
+    hash = "sha256-axUPS0clJrv9qznitKnHYTrFHA0RlkzXTQnHR+fsfjQ=";
   };
   sourceRoot = ".";
 
