From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.dearpygui: init at 2.3.1
Date: Tue, 15 Jul 2025 18:35:42 +0000
Message-ID: <425530.patch.394922a132d3@nixpkgs.nixlore.dev>
In-Reply-To: <425530@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530/commits/394922a132d338a0a4501c5cf44a553f1c557784
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dearpygui/default.nix      | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/dearpygui/default.nix

diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
new file mode 100644
index 000000000000..f5dd26a66bcf
--- /dev/null
+++ b/pkgs/development/python-modules/dearpygui/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  cmake,
+  ninja,
+  freetype,
+  glfw3,
+  imgui,
+  implot,
+  libx11,
+  libxi,
+  libxrandr,
+  libxinerama,
+  libxcursor,
+  libGL,
+  libxxf86vm,
+  pkg-config,
+  libxcrypt,
+}:
+let
+  version = "2.3.1";
+in
+buildPythonPackage (finalAttrs: {
+  pname = "DearPyGui";
+  version = lib.versions.majorMinor version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hoffstadt";
+    repo = "DearPyGui";
+    tag = "v${version}";
+    hash = "sha256-R0YndwH8jqfaw6ABYSX8ZLy1DNLPAC4/Ti2iBt/SycM=";
+  };
+
+  build-system = [
+    setuptools
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  dependencies = [
+    freetype
+    glfw3
+    libx11
+    libxi
+    libxrandr
+    libxinerama
+    libxcursor
+    libGL
+    libxxf86vm
+    libxcrypt
+    imgui
+    implot
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  pythonImportsCheck = [ "dearpygui" ];
+
+  meta = {
+    description = "Graphical User Interface Toolkit for Python";
+    homepage = "https://dearpygui.readthedocs.io/en/latest/";
+    downloadPage = "https://github.com/hoffstadt/DearPyGui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e7fd0811c60..de5f2e0c0ad7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4310,6 +4310,8 @@ self: super: with self; {
 
   deap = callPackage ../development/python-modules/deap { };
 
+  dearpygui = callPackage ../development/python-modules/dearpygui { };
+
   debian-inspector = callPackage ../development/python-modules/debian-inspector { };
 
   debianbts = callPackage ../development/python-modules/debianbts { };
