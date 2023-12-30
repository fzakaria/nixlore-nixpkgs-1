From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocrodjvu: init at 0.13.2
Date: Sat, 30 Dec 2023 19:05:35 +0000
Message-ID: <277773.patch.805d7318fe4a@nixpkgs.nixlore.dev>
In-Reply-To: <277773@nixpkgs.nixlore.dev>
References: <277773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277773/commits/805d7318fe4aa86afd44617ca756be03feedb554
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocrodjvu/package.nix | 75 ++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/oc/ocrodjvu/package.nix

diff --git a/pkgs/by-name/oc/ocrodjvu/package.nix b/pkgs/by-name/oc/ocrodjvu/package.nix
new file mode 100644
index 000000000000..e42ceb81f101
--- /dev/null
+++ b/pkgs/by-name/oc/ocrodjvu/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  djvulibre,
+  docbook-xsl-ns,
+  glibcLocales,
+  libxml2,
+  libxml2Python,
+  libxslt,
+  pkg-config,
+  tesseract5,
+  withCuneiform ? false,
+  cuneiform,
+  withGocr ? false,
+  gocr,
+  withOcrad ? false,
+  ocrad,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "ocrodjvu";
+  version = "0.13.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FriedrichFroebel";
+    repo = "ocrodjvu";
+    rev = version;
+    hash = "sha256-EiMCrRFUAJbu9QLgKpFIKqigCZ77lpTDD6AvZuMbyhA=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  propagatedBuildInputs =
+    [
+    ]
+    ++ lib.optional withCuneiform cuneiform
+    ++ lib.optional withGocr gocr
+    ++ lib.optional withOcrad ocrad;
+
+  dependencies = with python3Packages; [
+    lxml
+    python-djvulibre
+    pyicu
+    html5lib
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.unittestCheckHook
+    python3Packages.pillow
+    djvulibre
+    glibcLocales
+    libxml2
+    libxml2Python
+    tesseract5
+  ];
+
+  unittestFlagsArray = [
+    "tests"
+    "-v"
+  ];
+
+  meta = with lib; {
+    description = "Wrapper for OCR systems that allows you to perform OCR on DjVu files";
+    homepage = "https://github.com/FriedrichFroebel/ocrodjvu";
+    changelog = "https://github.com/FriedrichFroebel/ocrodjvu/blob/${version}/doc/changelog";
+    license = licenses.gpl2Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ dansbandit ];
+    mainProgram = "ocrodjvu";
+  };
+}
