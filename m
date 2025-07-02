From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sideband: init at 1.6.1
Date: Wed, 02 Jul 2025 01:13:59 +0000
Message-ID: <421656.patch.d9adaa3f712f@nixpkgs.nixlore.dev>
In-Reply-To: <421656@nixpkgs.nixlore.dev>
References: <421656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421656/commits/d9adaa3f712f73cbad25adbce6b67462ea38bd9b
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../si/sideband/fix-kv-packaging.patch        | 13 +++++
 pkgs/by-name/si/sideband/package.nix          | 56 +++++++++++++++++++
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/si/sideband/fix-kv-packaging.patch
 create mode 100644 pkgs/by-name/si/sideband/package.nix

diff --git a/pkgs/by-name/si/sideband/fix-kv-packaging.patch b/pkgs/by-name/si/sideband/fix-kv-packaging.patch
new file mode 100644
index 000000000000..98babdc68dc3
--- /dev/null
+++ b/pkgs/by-name/si/sideband/fix-kv-packaging.patch
@@ -0,0 +1,13 @@
+diff --git a/setup.py b/setup.py
+index 022ba5e..e3e9e60 100644
+--- a/setup.py
++++ b/setup.py
+@@ -37,7 +37,7 @@ __variant__ = get_variant()
+ 
+ def glob_paths(pattern):
+     out_files = []
+-    src_path = os.path.join(os.path.dirname(__file__), "kivymd")
++    src_path = os.path.join(os.path.dirname(__file__), "sbapp/kivymd")
+ 
+     for root, dirs, files in os.walk(src_path):
+         for file in files:
diff --git a/pkgs/by-name/si/sideband/package.nix b/pkgs/by-name/si/sideband/package.nix
new file mode 100644
index 000000000000..5caacf9e54ab
--- /dev/null
+++ b/pkgs/by-name/si/sideband/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  python312Packages,
+  fetchFromGitHub,
+  xclip,
+  xsel,
+}:
+
+python312Packages.buildPythonApplication rec {
+  pname = "sideband";
+  version = "1.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "markqvist";
+    repo = "Sideband";
+    tag = "${version}";
+    hash = "sha256-whrmeIcS4+KkDR0j2Cp1F2EkimSl4djSRrPHVQwiK2A=";
+  };
+
+  patches = [ ./fix-kv-packaging.patch ]; # https://github.com/markqvist/Sideband/pull/72
+
+  build-system = with python312Packages; [
+    setuptools
+  ];
+
+  dependencies = with python312Packages; [
+    pyaudio
+    pycodec2
+    audioop-lts
+    mistune
+    beautifulsoup4
+    sh
+    materialyoucolor
+    qrcode
+    pillow
+    kivy
+    lxmf
+    rns
+    numpy_1
+    ffpyplayer
+    lxst
+  ];
+
+  propagatedBuildInputs = [
+    xclip
+    xsel
+  ];
+
+  meta = {
+    description = "Extensible Reticulum LXMF messaging and LXST telephony client";
+    homepage = "https://github.com/markqvist/Sideband";
+    license = lib.licenses.cc-by-nc-sa-40;
+    mainProgram = "sideband";
+  };
+}
