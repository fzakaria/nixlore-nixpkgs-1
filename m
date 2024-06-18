From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xrgears: move to by-name
Date: Tue, 18 Jun 2024 00:45:03 +0000
Message-ID: <320650.patch.bae4966c75cd@nixpkgs.nixlore.dev>
In-Reply-To: <320650@nixpkgs.nixlore.dev>
References: <320650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320650/commits/bae4966c75cdc8db3235274b639f094bb4e22dea
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../applications/graphics/xrgears/default.nix | 60 -------------------
 pkgs/by-name/xr/xrgears/package.nix           | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 60 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/graphics/xrgears/default.nix
 create mode 100644 pkgs/by-name/xr/xrgears/package.nix

diff --git a/pkgs/applications/graphics/xrgears/default.nix b/pkgs/applications/graphics/xrgears/default.nix
deleted file mode 100644
index cdb0977b4e97..000000000000
--- a/pkgs/applications/graphics/xrgears/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib, stdenv
-, fetchFromGitLab
-, glm
-, glslang
-, meson
-, ninja
-, openxr-loader
-, pkg-config
-, vulkan-headers
-, vulkan-loader
-, xxd
-, SDL2
-, makeWrapper
-, libGL
-, glib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xrgears";
-  version = "unstable-2021-06-19";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "monado";
-    repo = "demos/xrgears";
-    rev = "6331b98e065494995c9cc4b48ccdd9d5ccaef461";
-    sha256 = "sha256-buw2beTPIWScq+3VQjUyF+uOwS6VF+mnAPHZ2eFGZjc=";
-  };
-
-  nativeBuildInputs = [
-    glslang
-    meson
-    ninja
-    pkg-config
-    xxd
-    makeWrapper
-  ];
-
-  buildInputs = [
-    glm
-    openxr-loader
-    vulkan-headers
-    vulkan-loader
-    glib
-  ];
-
-  fixupPhase = ''
-    wrapProgram $out/bin/xrgears \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ SDL2 libGL ]}
-  '';
-
-  meta = with lib; {
-    homepage = "https://gitlab.freedesktop.org/monado/demos/xrgears";
-    description = "OpenXR example using Vulkan for rendering";
-    mainProgram = "xrgears";
-    platforms = platforms.linux;
-    license = licenses.mit;
-    maintainers = with maintainers; [ expipiplus1 ];
-  };
-}
diff --git a/pkgs/by-name/xr/xrgears/package.nix b/pkgs/by-name/xr/xrgears/package.nix
new file mode 100644
index 000000000000..cdb0977b4e97
--- /dev/null
+++ b/pkgs/by-name/xr/xrgears/package.nix
@@ -0,0 +1,60 @@
+{ lib, stdenv
+, fetchFromGitLab
+, glm
+, glslang
+, meson
+, ninja
+, openxr-loader
+, pkg-config
+, vulkan-headers
+, vulkan-loader
+, xxd
+, SDL2
+, makeWrapper
+, libGL
+, glib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xrgears";
+  version = "unstable-2021-06-19";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "monado";
+    repo = "demos/xrgears";
+    rev = "6331b98e065494995c9cc4b48ccdd9d5ccaef461";
+    sha256 = "sha256-buw2beTPIWScq+3VQjUyF+uOwS6VF+mnAPHZ2eFGZjc=";
+  };
+
+  nativeBuildInputs = [
+    glslang
+    meson
+    ninja
+    pkg-config
+    xxd
+    makeWrapper
+  ];
+
+  buildInputs = [
+    glm
+    openxr-loader
+    vulkan-headers
+    vulkan-loader
+    glib
+  ];
+
+  fixupPhase = ''
+    wrapProgram $out/bin/xrgears \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ SDL2 libGL ]}
+  '';
+
+  meta = with lib; {
+    homepage = "https://gitlab.freedesktop.org/monado/demos/xrgears";
+    description = "OpenXR example using Vulkan for rendering";
+    mainProgram = "xrgears";
+    platforms = platforms.linux;
+    license = licenses.mit;
+    maintainers = with maintainers; [ expipiplus1 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e840bf055948..c884ef246cb4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34622,8 +34622,6 @@ with pkgs;
 
   xrestop = callPackage ../tools/X11/xrestop { };
 
-  xrgears = callPackage ../applications/graphics/xrgears { };
-
   xsd = callPackage ../development/libraries/xsd {
     stdenv = gcc9Stdenv;
   };
