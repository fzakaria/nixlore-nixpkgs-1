From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dangerzone: init at 0.9.1
Date: Sat, 10 May 2025 15:30:49 +0000
Message-ID: <405920.patch.45f95df711b8@nixpkgs.nixlore.dev>
In-Reply-To: <405920@nixpkgs.nixlore.dev>
References: <405920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405920/commits/45f95df711b88e21611de52faffdb8385d1e4ecb
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dangerzone/package.nix | 125 +++++++++++++++++++++++++
 pkgs/by-name/da/dangerzone/paths.patch |  21 +++++
 2 files changed, 146 insertions(+)
 create mode 100644 pkgs/by-name/da/dangerzone/package.nix
 create mode 100644 pkgs/by-name/da/dangerzone/paths.patch

diff --git a/pkgs/by-name/da/dangerzone/package.nix b/pkgs/by-name/da/dangerzone/package.nix
new file mode 100644
index 000000000000..c000ba60b70d
--- /dev/null
+++ b/pkgs/by-name/da/dangerzone/package.nix
@@ -0,0 +1,125 @@
+{
+  fetchFromGitHub,
+  fetchMazetteDeps,
+  fetchurl,
+  jq,
+  lib,
+  mazette,
+  podman,
+  python3Packages,
+  stdenv,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  version = "0.9.1";
+  src = fetchFromGitHub {
+    owner = "freedomofpress";
+    repo = "dangerzone";
+    tag = "v${version}";
+    hash = "sha256-BcBsFphIQ7JGOTeobGbbQopEptNWYxl3GOtRmDZDwAg=";
+  };
+  # note: the container SHA256 hashes are taken directly from upstream
+  container =
+    if stdenv.hostPlatform.isx86 then
+      fetchurl {
+        url = "https://github.com/freedomofpress/dangerzone/releases/download/v0.9.1/container-0.9.1-i686.tar";
+        sha256 = "ff210840ef3ba595aac3af5848829437c0fbf83cb775ea6fa200184986e3cc72";
+        meta.sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      }
+    else if stdenv.hostPlatform.isAarch64 then
+      fetchurl {
+        url = "https://github.com/freedomofpress/dangerzone/releases/download/v0.9.1/container-0.9.1-arm64.tar";
+        sha256 = "3e3396162c4b251165b936c0ccffbb59d7d387b8649b9e2bbde488921a6539b5";
+        meta.sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      }
+    else
+      throw "unsuppported platform ${stdenv.hostPlatform.system}";
+  mazette-cache = fetchMazetteDeps {
+    mazettefile = "${src}/pyproject.toml";
+    lockfile = "${src}/mazette.lock";
+    hash = "sha256-3IaQPl5llLZrMXiI3RdsqtYgAGb/Tv1HbISRzOv3C28=";
+  };
+in
+python3Packages.buildPythonApplication {
+  pname = "dangerzone";
+  inherit version;
+  pyproject = true;
+
+  inherit src;
+
+  patches = [
+    ./paths.patch
+  ];
+
+  nativeBuildInputs = [
+    jq
+    mazette
+  ];
+
+  nativeCheckInputs = [
+    podman
+    python3Packages.numpy
+    python3Packages.pytest-mock
+    python3Packages.pytest-qt
+    python3Packages.pytest-subprocess
+    python3Packages.pytestCheckHook
+    python3Packages.strip-ansi
+    writableTmpDirAsHomeHook
+  ];
+
+  build-system = [
+    python3Packages.poetry-core
+  ];
+
+  dependencies = [
+    python3Packages.click
+    python3Packages.colorama
+    python3Packages.markdown
+    python3Packages.packaging
+    python3Packages.platformdirs
+    python3Packages.pymupdf
+    python3Packages.pyside6
+    python3Packages.pyxdg
+    python3Packages.requests
+  ];
+
+  # podman doesn't work in the build sandbox, so we have to skip any tests which use it
+  disabledTests = [
+    "TestContainer"
+    "TestCliConversion"
+    "test_hancom_office"
+  ];
+  disabledTestPaths = [
+    "tests/gui" # flaky
+    "tests/test_large_set.py" # excessively long duration
+  ];
+
+  postBuild = ''
+    ln -s ${container} share/container.tar
+    tar xf ${container} --to-stdout index.json | jq -r '.manifests.[].annotations.["org.opencontainers.image.ref.name"]' > share/image-id.txt
+    XDG_CACHE_HOME=${mazette-cache} mazette install
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/dangerzone
+    cp -r share/* $out/share/dangerzone/
+    mkdir -p $out/share/applications
+    cp install/linux/press.freedom.dangerzone.desktop $out/share/applications/
+    mkdir -p $out/share/icons/hicolor/64x64
+    cp install/linux/press.freedom.dangerzone.png $out/share/icons/hicolor/64x64/
+  '';
+
+  meta = {
+    description = "Convert potentially dangerous documents or images to safe PDFs";
+    homepage = "https://dangerzone.rocks/";
+    license = lib.licenses.agpl3Plus;
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    maintainers = [ lib.maintainers.keysmashes ];
+    sourceProvenance = [ lib.sourceTypes.fromSource lib.sourceTypes.binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/da/dangerzone/paths.patch b/pkgs/by-name/da/dangerzone/paths.patch
new file mode 100644
index 000000000000..49f875705153
--- /dev/null
+++ b/pkgs/by-name/da/dangerzone/paths.patch
@@ -0,0 +1,21 @@
+diff --git a/dangerzone/util.py b/dangerzone/util.py
+index 6cae64377b..f626089f2f 100644
+--- a/dangerzone/util.py
++++ b/dangerzone/util.py
+@@ -26,7 +26,7 @@
+             app_path = bin_path.parent.parent
+             prefix = app_path / "Resources" / "share"
+         elif platform.system() == "Linux":
+-            prefix = Path(sys.prefix) / "share" / "dangerzone"
++            prefix = Path(__file__).parent.parent.parent.parent.parent / "share" / "dangerzone"
+         elif platform.system() == "Windows":
+             exe_path = Path(sys.executable)
+             dz_install_path = exe_path.parent
+@@ -54,6 +54,7 @@
+     #
+     # [1] https://tesseract-ocr.github.io/tessdoc/Installation.html
+     tessdata_dirs = [
++        get_resource_path("tessdata"),
+         Path("/usr/share/tessdata/"),  # on some Debian
+         Path("/usr/share/tesseract/tessdata/"),  # on Fedora
+         Path("/usr/share/tesseract-ocr/tessdata/"),  # ? (documented)
