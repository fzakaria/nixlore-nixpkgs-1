From: "Radik Islamov" <mail@vizqq.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xklb: init at 3.0.024
Date: Sat, 31 Aug 2024 00:29:06 +0000
Message-ID: <338506.patch.8f41b85c36d8@nixpkgs.nixlore.dev>
In-Reply-To: <338506@nixpkgs.nixlore.dev>
References: <338506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338506/commits/8f41b85c36d8a9466ec46736ec8008440c1311a7
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xklb/fix-duplicate.patch |  23 ++++++
 pkgs/by-name/xk/xklb/package.nix         | 101 +++++++++++++++++++++++
 2 files changed, 124 insertions(+)
 create mode 100644 pkgs/by-name/xk/xklb/fix-duplicate.patch
 create mode 100644 pkgs/by-name/xk/xklb/package.nix

diff --git a/pkgs/by-name/xk/xklb/fix-duplicate.patch b/pkgs/by-name/xk/xklb/fix-duplicate.patch
new file mode 100644
index 000000000000..0ac89d001490
--- /dev/null
+++ b/pkgs/by-name/xk/xklb/fix-duplicate.patch
@@ -0,0 +1,23 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index 806e4b4a..a049e9cb 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -58,7 +58,6 @@ homepage = "https://github.com/chapmanjacobd/library#readme"
+ repository = "https://github.com/chapmanjacobd/library/"
+ 
+ [project.scripts]
+-lb = "xklb.__main__:library"
+ library = "xklb.__main__:library"
+ 
+ [tool.pdm]
+@@ -77,8 +76,8 @@ exclude = [
+   "example_dbs/",
+ ]
+ 
+-[tool.hatch.build.force-include]
+-"xklb/assets/" = "xklb/assets/"
++[tool.hatch.build.targets.wheel]
++packages = ["xklb/"]
+ 
+ [tool.black]
+ line-length = 120
diff --git a/pkgs/by-name/xk/xklb/package.nix b/pkgs/by-name/xk/xklb/package.nix
new file mode 100644
index 000000000000..bff0ed97f761
--- /dev/null
+++ b/pkgs/by-name/xk/xklb/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gallery-dl,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "xklb";
+  version = "3.0.024";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "chapmanjacobd";
+    repo = "library";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-MGe5zwQuwWxaPd8KLRndzBlXuq/eZHOgVJfEDRCNkJU=";
+  };
+
+  # project has similar problem
+  # fix https://github.com/pypa/installer/issues/194
+  patches = [ ./fix-duplicate.patch ];
+
+  prePatch = ''
+    # doesn't exists in source distribution
+    sed -i "/^license.=\|^readme.=/d" pyproject.toml
+  '';
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    ffmpeg-python
+    ftfy
+    gallery-dl
+    humanize
+    ipython
+    lxml
+    markdown
+    mutagen
+    natsort
+    praw
+    puremagic
+    pysubs2
+    python-dateutil
+    python-mpv-jsonipc
+    regex
+    rich
+    screeninfo
+    sqlite-utils
+    tabulate
+    tinytag
+    yt-dlp
+  ];
+
+  optional-dependencies = with python3Packages; {
+    deluxe = [
+      aiohttp
+      annoy
+      catt
+      geopandas
+      pyexiftool
+      pymcdm
+      pyvirtualdisplay
+      scikit-learn
+      selenium-wire
+      subliminal
+      xattr
+      img2pdf
+      ocrmypdf
+      openpyxl
+      pdf2image
+      pillow
+      tqdm
+      # not exist in nixpkgs
+      # https://github.com/dleemiller/WordLlama
+      # wordllama
+    ];
+
+    fat = [
+      brotab
+      ghostscript
+      opencv-python
+      orjson
+      pypdf-table-extraction
+      textract-py3
+    ];
+  };
+
+  # lot of broken tests, need network, write, etc...
+  doCheck = false;
+
+  meta = {
+    mainProgram = "library";
+    description = "80+ CLI tools to build, browse, and blend your media library";
+    homepage = "https://github.com/chapmanjacobd/library";
+    changelog = "https://github.com/chapmanjacobd/library/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ vizid ];
+  };
+}
