From: "Rasmus Rendal" <rasmus@rend.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vocabsieve: init at 0.11.0
Date: Sun, 07 Jan 2024 12:43:40 +0000
Message-ID: <279361.patch.c69580f0ff7c@nixpkgs.nixlore.dev>
In-Reply-To: <279361@nixpkgs.nixlore.dev>
References: <279361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279361/commits/c69580f0ff7c953f99acb613285680d8f6639c29
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vocabsieve/default.nix | 71 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/games/vocabsieve/default.nix

diff --git a/pkgs/games/vocabsieve/default.nix b/pkgs/games/vocabsieve/default.nix
new file mode 100644
index 000000000000..e7e4b3bc93f9
--- /dev/null
+++ b/pkgs/games/vocabsieve/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  python3,
+  fetchFromGitHub,
+  python3Packages,
+  qtbase,
+  wrapQtAppsHook,
+  qtmultimedia,
+  gst_all_1,
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "vocabsieve";
+  version = "0.11.0";
+  format = "pyproject";
+  src = fetchFromGitHub {
+    owner = "FreeLanguageTools";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-7POxaMo37brZes1dz/bteGYN9MIkhVPiRIDMBPxw39A=";
+  };
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-vaapi
+    gst_all_1.gstreamer
+  ];
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    makeWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
+
+  buildInputs = [qtbase qtmultimedia python3Packages.setuptools];
+
+  propagatedBuildInputs = with python3Packages; [
+    markdownify
+    mobi
+    pymorphy3
+    pymorphy3-dicts-uk
+    pymorphy3-dicts-ru
+    simplemma
+    requests
+    readmdict
+    slpp
+    python-lzo
+    packaging
+    pyqtdarktheme
+    sentence-splitter
+    lxml
+    pystardict
+    flask
+    pysubs2
+    bidict
+    markdown
+    ebooklib
+    flask-sqlalchemy
+    pyqt5_with_qtmultimedia
+    (pyqtgraph.override {pyqt5 = pyqt5_with_qtmultimedia;})
+  ];
+
+  meta = with lib; {
+    description = "Simple sentence mining tool for language learning";
+    homepage = "https://github.com/FreeLanguageTools/vocabsieve";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.rasmusrendal ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8ab7f9f663dd..e2697045d706 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36252,6 +36252,8 @@ with pkgs;
 
   vnstat = callPackage ../applications/networking/vnstat { };
 
+  vocabsieve = libsForQt5.callPackage ../games/vocabsieve { };
+
   vocal = callPackage ../applications/audio/vocal { };
 
   volnoti = callPackage ../applications/misc/volnoti { };
