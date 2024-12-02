From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] comictagger: init at 1.5.5
Date: Mon, 02 Dec 2024 17:06:17 +0000
Message-ID: <361155.patch.2697e255c4c3@nixpkgs.nixlore.dev>
In-Reply-To: <361155@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155/commits/2697e255c4c37896a584e5567d32c42a82dff1f2
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comictagger/package.nix | 93 +++++++++++++++++++++++++
 1 file changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/co/comictagger/package.nix

diff --git a/pkgs/by-name/co/comictagger/package.nix b/pkgs/by-name/co/comictagger/package.nix
new file mode 100644
index 000000000000..915407f9c484
--- /dev/null
+++ b/pkgs/by-name/co/comictagger/package.nix
@@ -0,0 +1,93 @@
+{
+  fetchPypi,
+  imagemagick,
+  lib,
+  nix-update-script,
+  python3Packages,
+  qt5,
+  stdenvNoCC,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "comictagger";
+  version = "1.5.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-f/SS6mo5zIcNBN/FRMhRPMNOeB1BIqBhsAogjsmdjB0=";
+  };
+
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+    versionCheckHook
+    imagemagick
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    importlib-metadata
+    natsort
+    pathvalidate
+    pillow
+    py7zr
+    pycountry
+    pyicu
+    pyqt5
+    requests
+    text2digits
+    thefuzz
+    typing-extensions
+    unrar2-cffi # drop this when updating ComicTagger to version 1.6.0
+    wordninja
+  ];
+
+  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [ qt5.qtwayland ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Seven7zipArchiver test fails: Error reading in raw CIX!
+    "test_copy_from_archive"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    for size in 16 32 48 64 128 256 512; do
+      mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
+      magick convert -resize "$size"x"$size" comictaggerlib/graphics/app.png $out/share/icons/hicolor/"$size"x"$size"/apps/ComicTagger.png
+    done
+    install -D --mode=0644 --target-directory=$out/share/applications/ desktop-integration/linux/ComicTagger.desktop
+    substituteInPlace $out/share/applications/ComicTagger.desktop \
+      --replace-fail "Exec=%%CTSCRIPT%% %F" "Exec=comictagger %F" \
+      --replace-fail "Icon=/usr/local/share/comictagger/app.png" "Icon=ComicTagger"
+  '';
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  meta = {
+    description = "Multi-platform app for writing metadata to digital comics";
+    homepage = "https://github.com/comictagger/comictagger";
+    changelog = "https://github.com/comictagger/comictagger/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    platforms = with lib.platforms; darwin ++ linux ++ windows;
+    broken = !stdenvNoCC.hostPlatform.isLinux; # Not tested on other platforms.
+    maintainers = with lib.maintainers; [ jwillikers ];
+    mainProgram = "comictagger";
+  };
+}
