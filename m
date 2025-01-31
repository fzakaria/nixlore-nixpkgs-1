From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sideband: init at 1.3.0
Date: Fri, 31 Jan 2025 23:42:12 +0000
Message-ID: <378373.patch.fea8dd62c0a3@nixpkgs.nixlore.dev>
In-Reply-To: <378373@nixpkgs.nixlore.dev>
References: <378373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378373/commits/fea8dd62c0a35911a3aa168ad0d937ff965841e9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sideband/package.nix | 66 ++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/si/sideband/package.nix

diff --git a/pkgs/by-name/si/sideband/package.nix b/pkgs/by-name/si/sideband/package.nix
new file mode 100644
index 000000000000..2cd3b08e5438
--- /dev/null
+++ b/pkgs/by-name/si/sideband/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "sideband";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "markqvist";
+    repo = "Sideband";
+    tag = version;
+    hash = "sha256-tTduoP6Gh/8uy1a/qp8ohGpdDmsS61sNyaAQjdvvvb8=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "numpy"
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      rns
+      lxmf
+      kivy
+      pillow
+      qrcode
+      materialyoucolor
+      ffpyplayer
+      sh
+      numpy
+      mistune
+      beautifulsoup4
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      pycodec2
+      pyaudio
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      pyobjus
+    ];
+
+  pythonImportsCheck = [ "sbapp" ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
+    description = "LXMF client allowing you to communicate with people or LXMF-compatible systems over Reticulum networks";
+    homepage = "https://github.com/markqvist/Sideband";
+    changelog = "https://github.com/markqvist/Sideband/releases/tag/${version}";
+    license = lib.licenses.cc-by-nc-sa-40;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "sideband";
+  };
+}
