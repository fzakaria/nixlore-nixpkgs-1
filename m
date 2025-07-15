From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.dearpygui: init at 2.3.1
Date: Tue, 15 Jul 2025 18:35:42 +0000
Message-ID: <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
In-Reply-To: <425530@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530/commits/8e943d9beeb0e69f16cda82d64952170aa0468d5
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dearpygui/default.nix      | 100 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/development/python-modules/dearpygui/default.nix

diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
new file mode 100644
index 000000000000..3e5f13d58862
--- /dev/null
+++ b/pkgs/development/python-modules/dearpygui/default.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+  python,
+  autoPatchelfHook,
+  libGL,
+  libx11,
+  libxcursor,
+  libxi,
+  libxinerama,
+  libxrandr,
+  libxxf86vm,
+}:
+
+let
+  pythonVersionNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
+  systemToPlatform = {
+    "aarch64-linux" = "manylinux2014_aarch64";
+    "x86_64-linux" = "manylinux1_x86_64";
+    "aarch64-darwin" = "macosx_13_0_arm64";
+  };
+  hashes = {
+    "38-x86_64-linux" = "sha256-zX1jlp+xdDiLyMmTV/xxx5aot5nVPAMAnA0Qf9vM3K0=";
+    "39-x86_64-linux" = "sha256-/JZQWCKeXF/USLzh4/dJF0/HxowGFr710G9dMKdonsY=";
+    "310-x86_64-linux" = "sha256-Vc5xNyJYPxyHS/20WMw8DAkgDCAEGaMRKFNPeob5zP8=";
+    "311-x86_64-linux" = "sha256-aGQjtPijCq9X8QROxOOwh765zJslvoEs+S9Of+/0T9Y=";
+    "312-x86_64-linux" = "sha256-NktbaglTmZ/sdk1SnZuwssxqtu0GGI4N7SgjfBR1ypg=";
+    "313-x86_64-linux" = "sha256-4/ZMjUyuaKO1vht1MdCEAMy/Hk/wPHrPyFlU+YmT+GQ=";
+    "314-x86_64-linux" = "sha256-lTRCxycuV/Nobjk+3Fz2znPML0cUJzlzXfq+1APjN3A=";
+    "38-aarch64-linux" = "sha256-EObeBd0UQa2CAP9oatIEcA37kx9PoA5rWLSWQfDWmiY=";
+    "39-aarch64-linux" = "sha256-Ibvd6cd+5EcuR66jUeZJtyS6xZnrBBUV8QyM1YPbxKs=";
+    "310-aarch64-linux" = "sha256-hT6RLG0dVVcRwALw4bfTNVsRj+VqQt2pKzDg29ZSi3Y=";
+    "311-aarch64-linux" = "sha256-Almi23tsgkWawUArDUI4inzRgM2X19yzGlIQclwxcdM=";
+    "312-aarch64-linux" = "sha256-GZ3/69okXJ9ZqnwQw7f2KWMjfF90QVCtm+QJsnomYdM=";
+    "313-aarch64-linux" = "sha256-DYt6WgTNSm4l2/FiqgQFzxIUOhyCsz43HCDluo2TSfM=";
+    "314-aarch64-linux" = "sha256-Q6VhtdxYmUSjorRp5eaPGrNa44s9zfH4E+2dbgJBU/g=";
+    "310-aarch64-darwin" = "sha256-jD20LZSW4brtgRcUhxi7acq2cQZkNdnzEsr7kNDfUww=";
+    "311-aarch64-darwin" = "sha256-4an/u4RWAKtKFx2vLX56GJX1tEM+7SSNTKtCdmtV/f8=";
+    "312-aarch64-darwin" = "sha256-ax79Z1o1gXazt2wDlYelQ9QH2PuyzDZDpSfgq3wPVXc=";
+    "313-aarch64-darwin" = "sha256-0tKecrAxiGiTsyJp4UeO/x/WUVEubCvO2pEFnDvI7g4=";
+    "314-aarch64-darwin" = "sha256-4sur2NODMI6jUgNg4QDR6VyalXzSYkdDHNSSCyPDtW4=";
+  };
+in
+buildPythonPackage (finalAttrs: {
+  pname = "dearpygui";
+  version = "2.3.1";
+  format = "wheel";
+
+  # Upstream GitHub source archives produce a different hash on each download,
+  # so build from the stable wheels published on PyPI instead.
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    format = "wheel";
+    python = "cp${pythonVersionNoDot}";
+    abi = "cp${pythonVersionNoDot}";
+    dist = "cp${pythonVersionNoDot}";
+    platform =
+      systemToPlatform.${stdenv.hostPlatform.system}
+        or (throw "dearpygui: unsupported system ${stdenv.hostPlatform.system}");
+    hash =
+      hashes."${pythonVersionNoDot}-${stdenv.hostPlatform.system}"
+        or (throw "dearpygui: unsupported python/system combination ${pythonVersionNoDot}-${stdenv.hostPlatform.system}");
+  };
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
+  ];
+
+  dependencies = lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    libx11
+    libxcursor
+    libxi
+    libxinerama
+    libxrandr
+    libxxf86vm
+  ];
+
+  pythonImportsCheck = [ "dearpygui" ];
+
+  meta = {
+    description = "Graphical User Interface Toolkit for Python";
+    homepage = "https://dearpygui.readthedocs.io/en/latest/";
+    changelog = "https://github.com/hoffstadt/DearPyGui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b0efae879445..0a88e3cf6605 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4314,6 +4314,8 @@ self: super: with self; {
 
   deap = callPackage ../development/python-modules/deap { };
 
+  dearpygui = callPackage ../development/python-modules/dearpygui { };
+
   debian-inspector = callPackage ../development/python-modules/debian-inspector { };
 
   debianbts = callPackage ../development/python-modules/debianbts { };
