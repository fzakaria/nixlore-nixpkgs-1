From: "xgroleau" <xavgroleau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chore: updated to 1.8.0
Date: Thu, 24 Oct 2024 21:22:36 +0000
Message-ID: <351029.patch.0fd68a31294d@nixpkgs.nixlore.dev>
In-Reply-To: <351029@nixpkgs.nixlore.dev>
References: <351029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351029/commits/0fd68a31294dab4e83a1a2cba043316fe3c44fe2
X-GitHub-Login: xgroleau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slint-lsp/package.nix         | 66 +++++++++++++++++++
 .../tools/misc/slint-lsp/default.nix          | 63 ------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 67 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/sl/slint-lsp/package.nix
 delete mode 100644 pkgs/development/tools/misc/slint-lsp/default.nix

diff --git a/pkgs/by-name/sl/slint-lsp/package.nix b/pkgs/by-name/sl/slint-lsp/package.nix
new file mode 100644
index 000000000000..969457481da7
--- /dev/null
+++ b/pkgs/by-name/sl/slint-lsp/package.nix
@@ -0,0 +1,66 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchCrate
+, pkg-config
+, cmake
+, fontconfig
+, libGL
+, xorg
+, libxkbcommon
+, wayland
+  # Darwin Frameworks
+, AppKit
+, CoreGraphics
+, CoreServices
+, CoreText
+, Foundation
+, libiconv
+, OpenGL
+}:
+
+let
+  rpathLibs = [ fontconfig libGL xorg.libxcb xorg.libX11 xorg.libXcursor xorg.libXrandr xorg.libXi ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ libxkbcommon wayland ];
+in
+rustPlatform.buildRustPackage rec {
+  pname = "slint-lsp";
+  version = "1.8.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-Shgcjr0mlUNAobMAarZ7dFnXgPGzBHXs2KnUDT/8I2A=";
+  };
+
+  cargoHash = "sha256-wyzrFg3hwsJ7SV8KGLKo+gNHzLFpnMx9/jgMalGkufY=";
+
+  nativeBuildInputs = [ cmake pkg-config fontconfig ];
+  buildInputs = rpathLibs ++ [ xorg.libxcb.dev ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    AppKit
+    CoreGraphics
+    CoreServices
+    CoreText
+    Foundation
+    libiconv
+    OpenGL
+  ];
+
+  # Tests requires `i_slint_backend_testing` which is only a dev dependency
+  doCheck = false;
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux  ''
+    patchelf --set-rpath ${lib.makeLibraryPath rpathLibs} $out/bin/slint-lsp
+  '';
+
+  dontPatchELF = true;
+
+  meta = with lib; {
+    description = "Language Server Protocol (LSP) for Slint UI language";
+    mainProgram = "slint-lsp";
+    homepage = "https://slint-ui.com/";
+    changelog = "https://github.com/slint-ui/slint/blob/v${version}/CHANGELOG.md";
+    license = with licenses; [ gpl3Plus ];
+    maintainers = with maintainers; [ xgroleau ];
+  };
+}
diff --git a/pkgs/development/tools/misc/slint-lsp/default.nix b/pkgs/development/tools/misc/slint-lsp/default.nix
deleted file mode 100644
index f51b848a621a..000000000000
--- a/pkgs/development/tools/misc/slint-lsp/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchCrate
-, pkg-config
-, cmake
-, fontconfig
-, libGL
-, xorg
-, libxkbcommon
-, wayland
-  # Darwin Frameworks
-, AppKit
-, CoreGraphics
-, CoreServices
-, CoreText
-, Foundation
-, libiconv
-, OpenGL
-}:
-
-let
-  rpathLibs = [ fontconfig libGL xorg.libxcb xorg.libX11 xorg.libXcursor xorg.libXrandr xorg.libXi ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ libxkbcommon wayland ];
-in
-rustPlatform.buildRustPackage rec {
-  pname = "slint-lsp";
-  version = "1.5.1";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-wqAcHBHWtYavAakHLhHHCI+Yercgdtzo1EAOilsZOK0=";
-  };
-
-  cargoHash = "sha256-XjVXhXoGEhxWc+LZa0EsPiw3Gq2pg03YjKONTptSQvA=";
-
-  nativeBuildInputs = [ cmake pkg-config fontconfig ];
-  buildInputs = rpathLibs ++ [ xorg.libxcb.dev ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    AppKit
-    CoreGraphics
-    CoreServices
-    CoreText
-    Foundation
-    libiconv
-    OpenGL
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux  ''
-    patchelf --set-rpath ${lib.makeLibraryPath rpathLibs} $out/bin/slint-lsp
-  '';
-
-  dontPatchELF = true;
-
-  meta = with lib; {
-    description = "Language Server Protocol (LSP) for Slint UI language";
-    mainProgram = "slint-lsp";
-    homepage = "https://slint-ui.com/";
-    changelog = "https://github.com/slint-ui/slint/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [ gpl3Plus ];
-    maintainers = with maintainers; [ xgroleau ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e98ee48b794f..de02a9e0df68 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18385,7 +18385,7 @@ with pkgs;
 
   slimerjs = callPackage ../development/tools/slimerjs { };
 
-  slint-lsp = callPackage ../development/tools/misc/slint-lsp {
+  slint-lsp = callPackage ../by-name/sl/slint-lsp/package.nix {
     inherit (darwin.apple_sdk_11_0.frameworks) AppKit CoreGraphics CoreServices CoreText Foundation OpenGL;
   };
 
