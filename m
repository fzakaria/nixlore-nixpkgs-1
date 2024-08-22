From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scopehal-apps: init at unstable-2024-08-22
Date: Thu, 22 Aug 2024 23:32:29 +0000
Message-ID: <336646.patch.05c82673cae3@nixpkgs.nixlore.dev>
In-Reply-To: <336646@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646/commits/05c82673cae335c0c881f13a99e0a3bf8bec9a53
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Hans Baier <foss@hans-baier.de>
---
 pkgs/by-name/sc/scopehal-apps/package.nix | 79 +++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/sc/scopehal-apps/package.nix

diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
new file mode 100644
index 000000000000..9b13dcf52be5
--- /dev/null
+++ b/pkgs/by-name/sc/scopehal-apps/package.nix
@@ -0,0 +1,79 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gtkmm3,
+  cairomm,
+  yaml-cpp,
+  glfw,
+  libtirpc,
+  liblxi,
+  libsigcxx,
+  glew,
+  zstd,
+  wrapGAppsHook4,
+  shaderc,
+  vulkan-headers,
+  vulkan-loader,
+  vulkan-tools,
+  glslang,
+  spirv-tools,
+  ffts,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "scopehal-apps";
+  version = "0-unstable-2024-09-16";
+
+  src = fetchFromGitHub {
+    owner = "ngscopeclient";
+    repo = "scopehal-apps";
+    rev = "d2a1a2f17e9398a3f60c99483dd2f6dbc2e62efc";
+    hash = "sha256-FQoaTuL6mEqnH8oNXwHpDcOEAPGExqj6lhrUhZ9VAQ4=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    shaderc
+    spirv-tools
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    cairomm
+    ffts
+    glew
+    glfw
+    glslang
+    gtkmm3
+    liblxi
+    libsigcxx
+    libtirpc
+    vulkan-headers
+    vulkan-loader
+    vulkan-tools
+    yaml-cpp
+    zstd
+  ];
+
+  # Targets InitializeSearchPaths
+  postPatch = ''
+    substituteInPlace lib/scopehal/scopehal.cpp \
+      --replace-fail '"/share/' '"/../share/'
+  '';
+
+  meta = {
+    description = "Advanced test & measurement remote control and analysis suite";
+    homepage = "https://www.ngscopeclient.org/";
+    license = lib.licenses.bsd3;
+    mainProgram = "ngscopeclient";
+    maintainers = with lib.maintainers; [ bgamari ];
+    platforms = lib.platforms.linux;
+  };
+}
