From: "Nova Hahn" <mail@novahahn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] extract_otp_secrets: init at 2.11.0
Date: Wed, 09 Jul 2025 13:01:55 +0000
Message-ID: <423777.patch.5638c458ef84@nixpkgs.nixlore.dev>
In-Reply-To: <423777@nixpkgs.nixlore.dev>
References: <423777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423777/commits/5638c458ef84404f68c72a3db7d8655febf13807
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ex/extract_otp_secrets/dependencies.diff  | 12 +++
 .../ex/extract_otp_secrets/package.nix        | 93 +++++++++++++++++++
 2 files changed, 105 insertions(+)
 create mode 100644 pkgs/by-name/ex/extract_otp_secrets/dependencies.diff
 create mode 100644 pkgs/by-name/ex/extract_otp_secrets/package.nix

diff --git a/pkgs/by-name/ex/extract_otp_secrets/dependencies.diff b/pkgs/by-name/ex/extract_otp_secrets/dependencies.diff
new file mode 100644
index 000000000000..baa47d2ef66d
--- /dev/null
+++ b/pkgs/by-name/ex/extract_otp_secrets/dependencies.diff
@@ -0,0 +1,12 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 7364948..d67c580 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,7 +1,5 @@
+ [build-system]
+ requires = [
+-  "pip",
+-  "nuitka",
+   # https://setuptools-git-versioning.readthedocs.io/en/latest/differences.html
+   "setuptools>=64.0.0",
+   "setuptools-git-versioning",
diff --git a/pkgs/by-name/ex/extract_otp_secrets/package.nix b/pkgs/by-name/ex/extract_otp_secrets/package.nix
new file mode 100644
index 000000000000..981263ab3b4c
--- /dev/null
+++ b/pkgs/by-name/ex/extract_otp_secrets/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  copyDesktopItems,
+  fetchFromGitHub,
+  makeDesktopItem,
+  python3Packages,
+}:
+
+let
+  pyPkgs = python3Packages.overrideScope (
+    self: super: {
+      opencv4 = super.opencv4.override {
+        enableGtk3 = true;
+      };
+    }
+  );
+in
+pyPkgs.buildPythonApplication rec {
+  pname = "extract_otp_secrets";
+  version = "2.11.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "scito";
+    repo = "extract_otp_secrets";
+    tag = "v${version}";
+    hash = "sha256-deN+UOPE8S13QdUdxEdv1jx7ZAgUnrXp9jObWpo0NEw=";
+  };
+
+  build-system = with pyPkgs; [
+    setuptools
+    setuptools-git-versioning
+  ];
+
+  dependencies = with pyPkgs; [
+    colorama
+    opencv4
+    pillow
+    protobuf
+    pyzbar
+    qrcode
+    qreader_1
+  ];
+
+  prePatch = ''
+    # pythonRuntimeDepsCheck does not recognize that opencv-contrib-python is installed
+    # even though opencv is built with contrib (by default)
+    substituteInPlace pyproject.toml requirements.txt \
+      --replace-warn opencv-contrib-python opencv-python
+  '';
+
+  patches = [
+    # Remove the build-time dependencies on Nuitka and Pip. They are not used when installing
+    # the package as we do but only for building the single-file executables.
+    ./dependencies.diff
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+  ];
+
+  nativeCheckInputs = with pyPkgs; [
+    pytestCheckHook
+    pytest-mock
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      desktopName = pname;
+      name = pname;
+      genericName = "Extract OTP secrets from QR codes";
+      exec = meta.mainProgram;
+      categories = [
+        "Utility"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Extracts OTP secrets from QR codes exported by 2FA apps";
+    longDescription = ''
+      Extracts one time password (OTP) secrets from QR codes exported by
+      two-factor authentication (2FA) apps such as "Google Authenticator". The
+      exported QR codes from authentication apps can be captured by camera,
+      read from images, or read from text files. The secrets can be exported to
+      JSON or CSV, or printed as QR codes to console.
+    '';
+    license = lib.licenses.gpl3Plus;
+    homepage = "https://github.com/scito/extract_otp_secrets";
+    maintainers = with lib.maintainers; [ nova ];
+    mainProgram = pname;
+  };
+}
