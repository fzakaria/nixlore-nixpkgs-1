From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] drm_info: moved to by-name
Date: Fri, 04 Oct 2024 13:56:54 +0000
Message-ID: <346436.patch.88abcf8ed6c8@nixpkgs.nixlore.dev>
In-Reply-To: <346436@nixpkgs.nixlore.dev>
References: <346436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346436/commits/88abcf8ed6c828d3fd737a4c0d9b5bdf32ddc2dd
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drm_info/package.nix        | 50 +++++++++++++++++++++
 pkgs/development/tools/drm_info/default.nix | 50 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/dr/drm_info/package.nix
 delete mode 100644 pkgs/development/tools/drm_info/default.nix

diff --git a/pkgs/by-name/dr/drm_info/package.nix b/pkgs/by-name/dr/drm_info/package.nix
new file mode 100644
index 000000000000..c3e8f1e57e8f
--- /dev/null
+++ b/pkgs/by-name/dr/drm_info/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  libdrm,
+  json_c,
+  pciutils,
+  meson,
+  ninja,
+  pkg-config,
+  scdoc,
+}:
+
+let
+  version = "2.7.0";
+in
+stdenv.mkDerivation {
+  pname = "drm_info";
+  inherit version;
+
+  src = fetchFromGitLab {
+    owner = "emersion";
+    repo = "drm_info";
+    domain = "gitlab.freedesktop.org";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-pgYhZtmyhuhxBiiTRdrEp/YsuwrD6KK/ahfO2L3mfM8=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libdrm
+    json_c
+    pciutils
+    scdoc
+  ];
+
+  meta = {
+    description = "Small utility to dump info about DRM devices";
+    mainProgram = "drm_info";
+    homepage = "https://gitlab.freedesktop.org/emersion/drm_info";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ momeemt ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/drm_info/default.nix b/pkgs/development/tools/drm_info/default.nix
deleted file mode 100644
index c3e8f1e57e8f..000000000000
--- a/pkgs/development/tools/drm_info/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  libdrm,
-  json_c,
-  pciutils,
-  meson,
-  ninja,
-  pkg-config,
-  scdoc,
-}:
-
-let
-  version = "2.7.0";
-in
-stdenv.mkDerivation {
-  pname = "drm_info";
-  inherit version;
-
-  src = fetchFromGitLab {
-    owner = "emersion";
-    repo = "drm_info";
-    domain = "gitlab.freedesktop.org";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-pgYhZtmyhuhxBiiTRdrEp/YsuwrD6KK/ahfO2L3mfM8=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    libdrm
-    json_c
-    pciutils
-    scdoc
-  ];
-
-  meta = {
-    description = "Small utility to dump info about DRM devices";
-    mainProgram = "drm_info";
-    homepage = "https://gitlab.freedesktop.org/emersion/drm_info";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ momeemt ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20802383bd4c..3aaa42eb3125 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17686,8 +17686,6 @@ with pkgs;
 
   drip = callPackage ../development/tools/drip { };
 
-  drm_info = callPackage ../development/tools/drm_info { };
-
   dura = callPackage ../development/tools/misc/dura {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
