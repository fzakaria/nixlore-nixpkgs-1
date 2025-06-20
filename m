From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallrizz: init at 1.4.0
Date: Fri, 20 Jun 2025 08:16:47 +0000
Message-ID: <418368.patch.69096c375232@nixpkgs.nixlore.dev>
In-Reply-To: <418368@nixpkgs.nixlore.dev>
References: <418368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418368/commits/69096c3752326e7532a9cc5b8589f2196aef35dd
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wallrizz/package.nix | 78 ++++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/wa/wallrizz/package.nix

diff --git a/pkgs/by-name/wa/wallrizz/package.nix b/pkgs/by-name/wa/wallrizz/package.nix
new file mode 100644
index 000000000000..d8e75735a140
--- /dev/null
+++ b/pkgs/by-name/wa/wallrizz/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  quickjs,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  qjsExtLib = fetchFromGitHub {
+    owner = "ctn-malone";
+    repo = "qjs-ext-lib";
+    tag = "0.16.1";
+    hash = "sha256-oq8MFXo2grwz11Tv7HMetwYKOpbgMmeqxd1caFBi57U=";
+  };
+  justjs-scripts = fetchFromGitHub {
+    owner = "5hubham5ingh";
+    repo = "justjs";
+    rev = "10b0c16e5d01ff0d1560d412cd1c19146d45a984";
+    hash = "sha256-FWIS6f16wIvTgpEUxhCeYL94Jp8b19X4Nx6oww7sbU0=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wallrizz";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "5hubham5ingh";
+    repo = "WallRizz";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-v3dulDrbvAvwgeDlDt7um2qmZOkBkd5alaq8hyfgGfQ=";
+  };
+
+  sourceRoot = "source/src";
+
+  nativeBuildInputs = [
+    quickjs
+  ];
+
+  preConfigure = ''
+    cp -r ${qjsExtLib} ../../qjs-ext-lib
+    cp -r ${justjs-scripts} ../../justjs
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    qjsc -flto -D extensionHandlerWorker.js -o WallRizz main.js
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 WallRizz $out/bin/wallrizz
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal based wallpaper and system theme manager";
+    longDescription = "A terminal-based wallpaper manager that displays wallpapers in a grid, allowing users to select and set wallpapers while automatically customizing application color themes based on the chosen wallpaper. It also enables browsing and downloading wallpapers from a GitHub repository.";
+    mainProgram = "wallrizz";
+    homepage = "https://github.com/5hubham5ingh/wallrizz";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qweered ];
+  };
+})
