From: "Hans Baier" <foss@hans-baier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add pkgs/applications/science/electronics/scopehal-apps
Date: Mon, 18 Mar 2024 04:17:24 +0000
Message-ID: <296816.patch.c48c8c52dc84@nixpkgs.nixlore.dev>
In-Reply-To: <296816@nixpkgs.nixlore.dev>
References: <296816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296816/commits/c48c8c52dc8469789d6f17f2d7b6b54b4f2ef767
X-GitHub-Login: hansfbaier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../electronics/scopehal-apps/default.nix     | 76 +++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/scopehal-apps/default.nix

diff --git a/pkgs/applications/science/electronics/scopehal-apps/default.nix b/pkgs/applications/science/electronics/scopehal-apps/default.nix
new file mode 100644
index 000000000000..d32ec0d55951
--- /dev/null
+++ b/pkgs/applications/science/electronics/scopehal-apps/default.nix
@@ -0,0 +1,76 @@
+{ stdenv, breakpointHook, fetchFromGitHub, makeWrapper,
+  cmake, git, lib, pkg-config,
+  libsigcxx, gtkmm3, cairomm, yaml-cpp, catch2, glfw, libtirpc, liblxi,
+  glew, libllvm, libdrm, elfutils, libxcb, zstd, libxshmfence, xcbutilkeysyms,
+  systemd,
+  shaderc, vulkan-headers, vulkan-loader, vulkan-tools, glslang, spirv-tools,
+  ffts,
+  ... }:
+stdenv.mkDerivation rec {
+  pname = "scopehal-apps";
+  version = "b589830";
+
+  src = fetchFromGitHub {
+    owner = "ngscopeclient";
+    repo = "scopehal-apps";
+    rev = "b58983056b0b6a628c97e6fbf57be3cc010717d4";
+    hash = "sha256-r07Ko9YTR5sd4Yuz8daoQU2BS3pUCkmGDVS5KzTU/bA=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake git makeWrapper ];
+  buildInputs = [
+    pkg-config
+    libsigcxx
+    gtkmm3
+    cairomm
+    yaml-cpp
+    catch2
+    glfw
+    libtirpc
+    liblxi
+    glew
+    libllvm
+    libdrm
+    elfutils
+    libxcb
+    zstd
+    libxshmfence
+    xcbutilkeysyms
+    systemd
+    vulkan-headers
+    vulkan-loader
+    vulkan-tools
+    spirv-tools
+    glslang
+    shaderc
+    ffts
+ ];
+
+  libraryPaths =
+    let
+      outPathOf = x: if (builtins.hasAttr "lib" x)
+                      then x.lib.outPath
+                      else x.out.outPath;
+      libAppend = x: "${outPathOf x}/lib";
+    in
+      builtins.concatStringsSep ":" (map libAppend buildInputs);
+
+  cmakeFlags = [
+    "-DCURRENT_GIT_VERSION=${lib.substring 0 7 src.rev}"
+    "-Wno-deprecated"
+  ];
+
+  postInstall = ''
+    ln -s $out/share $out/bin/
+    mv -v $out/bin/ngscopeclient $out/bin/ngscopeclient-unwrapped
+    makeWrapper $out/bin/ngscopeclient-unwrapped $out/bin/ngscopeclient --set LD_LIBRARY_PATH="${libraryPaths}"
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.ngscopeclient.org/";
+    license = licenses.bsd3;
+    maintainers = with lib.maintainers; [ thoughtpolice hansfbaier ];
+    platforms = lib.platforms.linux;
+  };
+}
