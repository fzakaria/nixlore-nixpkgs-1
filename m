From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] vkd3d-proton: migrate to by-name
Date: Fri, 02 Aug 2024 14:36:08 +0000
Message-ID: <331789.patch.02a0acfd655f@nixpkgs.nixlore.dev>
In-Reply-To: <331789@nixpkgs.nixlore.dev>
References: <331789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331789/commits/02a0acfd655ff647f1a80fa1930e8b3c032798c9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vkd3d-proton/package.nix      | 41 +++++++++++++++++++
 .../libraries/vkd3d-proton/default.nix        | 41 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/vk/vkd3d-proton/package.nix
 delete mode 100644 pkgs/development/libraries/vkd3d-proton/default.nix

diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
new file mode 100644
index 000000000000..e930d19ba423
--- /dev/null
+++ b/pkgs/by-name/vk/vkd3d-proton/package.nix
@@ -0,0 +1,41 @@
+{ lib, stdenv, fetchFromGitHub, meson, ninja, wine, glslang }:
+
+let
+  # these are both embedded in the output files
+  rev = "83308675078e9ea263fa8c37af95afdd15b3ab71";
+  # git describe --tags
+  shortRev = builtins.substring 0 8 rev;
+  realVersion = "v2.8-302-g${shortRev}";
+in
+
+stdenv.mkDerivation rec {
+  pname = "vkd3d-proton";
+  version = "unstable-2023-04-21";
+
+  nativeBuildInputs = [ meson ninja wine glslang ];
+
+  src = fetchFromGitHub {
+    owner = "HansKristian-Work";
+    repo = pname;
+    inherit rev;
+    hash = "sha256-iLpVvYmWhqy0rbbyJoT+kxzIqp68Vsb/TkihGtQQucU=";
+    fetchSubmodules = true;
+  };
+
+  prePatch = ''
+    substituteInPlace meson.build \
+      --replace "vkd3d_build = vcs_tag(" \
+                "vkd3d_build = vcs_tag( fallback : '${shortRev}'", \
+      --replace "vkd3d_version = vcs_tag(" \
+                "vkd3d_version = vcs_tag( fallback : '${realVersion}'",
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/HansKristian-Work/vkd3d-proton";
+    description =
+      "A fork of VKD3D, which aims to implement the full Direct3D 12 API on top of Vulkan";
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [ expipiplus1 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/vkd3d-proton/default.nix b/pkgs/development/libraries/vkd3d-proton/default.nix
deleted file mode 100644
index e930d19ba423..000000000000
--- a/pkgs/development/libraries/vkd3d-proton/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja, wine, glslang }:
-
-let
-  # these are both embedded in the output files
-  rev = "83308675078e9ea263fa8c37af95afdd15b3ab71";
-  # git describe --tags
-  shortRev = builtins.substring 0 8 rev;
-  realVersion = "v2.8-302-g${shortRev}";
-in
-
-stdenv.mkDerivation rec {
-  pname = "vkd3d-proton";
-  version = "unstable-2023-04-21";
-
-  nativeBuildInputs = [ meson ninja wine glslang ];
-
-  src = fetchFromGitHub {
-    owner = "HansKristian-Work";
-    repo = pname;
-    inherit rev;
-    hash = "sha256-iLpVvYmWhqy0rbbyJoT+kxzIqp68Vsb/TkihGtQQucU=";
-    fetchSubmodules = true;
-  };
-
-  prePatch = ''
-    substituteInPlace meson.build \
-      --replace "vkd3d_build = vcs_tag(" \
-                "vkd3d_build = vcs_tag( fallback : '${shortRev}'", \
-      --replace "vkd3d_version = vcs_tag(" \
-                "vkd3d_version = vcs_tag( fallback : '${realVersion}'",
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/HansKristian-Work/vkd3d-proton";
-    description =
-      "A fork of VKD3D, which aims to implement the full Direct3D 12 API on top of Vulkan";
-    license = licenses.lgpl21;
-    maintainers = with maintainers; [ expipiplus1 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee98649d944a..41b40791ca70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24365,8 +24365,6 @@ with pkgs;
     hdf5 = hdf5.override { usev110Api = true; };
   };
 
-  vkd3d-proton = callPackage ../development/libraries/vkd3d-proton {};
-
   vkdisplayinfo = callPackage ../tools/graphics/vkdisplayinfo { };
 
   vkdt = callPackage ../applications/graphics/vkdt { };
