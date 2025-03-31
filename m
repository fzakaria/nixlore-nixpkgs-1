From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] portaudiocpp: split off from portaudio
Date: Mon, 31 Mar 2025 19:24:05 +0000
Message-ID: <394989.patch.f754f9adc0fc@nixpkgs.nixlore.dev>
In-Reply-To: <394989@nixpkgs.nixlore.dev>
References: <394989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394989/commits/f754f9adc0fc53447948649e5fe223067f32c4c5
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudiocpp/package.nix | 67 ++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/po/portaudiocpp/package.nix

diff --git a/pkgs/by-name/po/portaudiocpp/package.nix b/pkgs/by-name/po/portaudiocpp/package.nix
new file mode 100644
index 000000000000..03e8736b6a8d
--- /dev/null
+++ b/pkgs/by-name/po/portaudiocpp/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  portaudio,
+  cmake,
+  pkg-config,
+  tre,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "portaudiocpp";
+  inherit (portaudio) version src;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/bindings/cpp";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [ tre ];
+  propagatedBuildInputs = [ portaudio ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
+  postPatch = ''
+    # allow compilation of C sources
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'project(PortAudioCpp VERSION 19.8 LANGUAGES CXX)' \
+                     'project(PortAudioCpp VERSION 19.8 LANGUAGES C CXX)'
+
+    # correct installation paths
+    substituteInPlace cmake/portaudiocpp.pc.in \
+      --replace-fail 'prefix=@PC_PREFIX@' \
+                     'prefix=@CMAKE_INSTALL_PREFIX@' \
+      --replace-fail 'libdir=''${prefix}/lib' \
+                     'libdir=@CMAKE_INSTALL_FULL_LIBDIR@' \
+      --replace-fail 'includedir=''${prefix}/include' \
+                     'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+  '';
+
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "PortAudio C++ bindings";
+    inherit (portaudio.meta)
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+
+    pkgConfigModules = [ "portaudiocpp" ];
+  };
+})
