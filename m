From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.lxst: init at 0.3.0
Date: Wed, 02 Jul 2025 01:13:58 +0000
Message-ID: <421656.patch.c4cde9658047@nixpkgs.nixlore.dev>
In-Reply-To: <421656@nixpkgs.nixlore.dev>
References: <421656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421656/commits/c4cde9658047b23bc1b095c8f740bce927287ba7
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lxst/default.nix           | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/lxst/default.nix

diff --git a/pkgs/development/python-modules/lxst/default.nix b/pkgs/development/python-modules/lxst/default.nix
new file mode 100644
index 000000000000..e67182f8561a
--- /dev/null
+++ b/pkgs/development/python-modules/lxst/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  lxmf,
+  numpy_1,
+  pycodec2,
+  rns,
+  soundcard,
+}:
+
+buildPythonPackage rec {
+  pname = "lxst";
+  version = "0.3.0-unstable-2025-05-12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "markqvist";
+    repo = "lxst";
+    rev = "a0098cf74fb68d615c14951ccebae75d7797e374";
+    hash = "sha256-Lb13M1Au+DOK7Uxcieo+57r6pnNtJdtESPUXVAoODO8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pycodec2
+    numpy_1
+    rns
+    lxmf
+    (soundcard.override { numpy = numpy_1; })
+  ];
+
+  meta = {
+    description = "Simple and flexible real-time streaming format and delivery protocol for Reticulum";
+    homepage = "https://github.com/markqvist/LXST";
+    license = lib.licenses.cc-by-nc-nd-40;
+    mainProgram = "rnphone";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8a25f27640e1..8f07313b0b8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8616,6 +8616,8 @@ self: super: with self; {
 
   lxml-stubs = callPackage ../development/python-modules/lxml-stubs { };
 
+  lxst = callPackage ../development/python-modules/lxst { };
+
   lyricwikia = callPackage ../development/python-modules/lyricwikia { };
 
   lz4 = callPackage ../development/python-modules/lz4 { };
