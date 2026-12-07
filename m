From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprscreenshot: init at 0.1.0
Date: Mon, 07 Dec 2026 23:41:43 +0000
Message-ID: <599005.patch.081b2547a3ae@nixpkgs.nixlore.dev>
In-Reply-To: <599005@nixpkgs.nixlore.dev>
References: <599005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599005/commits/081b2547a3ae828562764f32f396b64997e1dd21
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (GPT-6.2)
---
 pkgs/by-name/hy/hyprscreenshot/package.nix | 104 +++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyprscreenshot/package.nix

diff --git a/pkgs/by-name/hy/hyprscreenshot/package.nix b/pkgs/by-name/hy/hyprscreenshot/package.nix
new file mode 100644
index 000000000000..bf67bc87c93c
--- /dev/null
+++ b/pkgs/by-name/hy/hyprscreenshot/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  gcc16Stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  cairo,
+  hyprtoolkit,
+  hyprutils,
+  libdrm,
+  libpng,
+  libxkbcommon,
+  pixman,
+  makeBinaryWrapper,
+  wl-clipboard,
+  libnotify,
+  tesseract5,
+  gtest,
+  ocrLanguages ? [ ],
+}:
+
+let
+  tesseract = tesseract5.override {
+    enableLanguages = lib.unique ([ "eng" ] ++ ocrLanguages);
+  };
+in
+
+gcc16Stdenv.mkDerivation (finalAttrs: {
+  pname = "hyprscreenshot";
+  version = "0.1.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "hyprwm";
+    repo = "hyprscreenshot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EuAXaDaZKIhgbDkSTRe5HjBANTQlgZPzIkAJ7zqvdDE=";
+  };
+
+  # Allow running tests in Release builds.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "set(BUILD_TESTING OFF)" ""
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    cairo
+    hyprtoolkit
+    hyprutils
+    libdrm
+    libpng
+    libxkbcommon
+    pixman
+  ];
+
+  checkInputs = [
+    gtest
+  ];
+
+  nativeCheckInputs = [
+    tesseract
+  ];
+
+  doCheck = true;
+
+  preCheck = ''
+    export LD_LIBRARY_PATH="${lib.makeLibraryPath [ tesseract ]}:$LD_LIBRARY_PATH"
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
+  ];
+
+  strictDeps = true;
+
+  postFixup = ''
+    wrapProgram $out/bin/hyprscreenshot \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          wl-clipboard
+          libnotify
+          tesseract
+        ]
+      }
+    # Tesseract is loaded dynamically at runtime.
+    patchelf --add-rpath ${lib.makeLibraryPath [ tesseract ]} $out/bin/.hyprscreenshot-wrapped
+  '';
+
+  meta = {
+    description = "Screenshot utility for Wayland";
+    homepage = "https://github.com/hyprwm/hyprscreenshot";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ r1w1s1 ];
+    teams = [ lib.teams.hyprland ];
+    mainProgram = "hyprscreenshot";
+    platforms = lib.platforms.linux;
+  };
+})
