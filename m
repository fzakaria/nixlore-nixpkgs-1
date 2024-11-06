From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quickder: move to pkgs/by-name, reformat
Date: Wed, 06 Nov 2024 00:28:36 +0000
Message-ID: <353936.patch.fe5219cf42fd@nixpkgs.nixlore.dev>
In-Reply-To: <353936@nixpkgs.nixlore.dev>
References: <353936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353936/commits/fe5219cf42fdd3814cb3311a3e997aa42c48fbf1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickder/package.nix          | 61 +++++++++++++++++++
 .../libraries/quickder/default.nix            | 59 ------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 61 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/qu/quickder/package.nix
 delete mode 100644 pkgs/development/libraries/quickder/default.nix

diff --git a/pkgs/by-name/qu/quickder/package.nix b/pkgs/by-name/qu/quickder/package.nix
new file mode 100644
index 000000000000..4e66ebf5f360
--- /dev/null
+++ b/pkgs/by-name/qu/quickder/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  python3,
+  cmake,
+  doxygen,
+  graphviz,
+  quickmem,
+  arpa2common,
+  arpa2cm,
+  ensureNewerSourcesForZipFilesHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "quickder";
+  version = "1.7.1";
+
+  src = fetchFromGitLab {
+    owner = "arpa2";
+    repo = "quick-der";
+    rev = "v${version}";
+    hash = "sha256-f+ph5PL+uWRkswpOLDwZFWjh938wxoJ6xocJZ2WZLEk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    graphviz
+    ensureNewerSourcesForZipFilesHook
+  ];
+
+  buildInputs = [
+    arpa2cm
+    arpa2common
+    (python3.withPackages (
+      ps: with ps; [
+        asn1ate
+        colored
+        pyparsing
+        setuptools
+        six
+      ]
+    ))
+    quickmem
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py --replace 'pyparsing==' 'pyparsing>='
+  '';
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Quick (and Easy) DER, a Library for parsing ASN.1";
+    homepage = "https://gitlab.com/arpa2/quick-der/";
+    license = licenses.bsd2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ leenaars ];
+  };
+}
diff --git a/pkgs/development/libraries/quickder/default.nix b/pkgs/development/libraries/quickder/default.nix
deleted file mode 100644
index c3de38398084..000000000000
--- a/pkgs/development/libraries/quickder/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, python3
-, cmake
-, doxygen
-, graphviz
-, quickmem
-, arpa2common
-, arpa2cm
-, ensureNewerSourcesForZipFilesHook
-}:
-
-stdenv.mkDerivation rec {
-  pname = "quickder";
-  version = "1.7.1";
-
-  src = fetchFromGitLab {
-    owner = "arpa2";
-    repo = "quick-der";
-    rev = "v${version}";
-    hash = "sha256-f+ph5PL+uWRkswpOLDwZFWjh938wxoJ6xocJZ2WZLEk=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    graphviz
-    ensureNewerSourcesForZipFilesHook
-  ];
-
-  buildInputs = [
-    arpa2cm
-    arpa2common
-    (python3.withPackages (ps: with ps; [
-      asn1ate
-      colored
-      pyparsing
-      setuptools
-      six
-    ]))
-    quickmem
-  ];
-
-
-  postPatch = ''
-    substituteInPlace setup.py --replace 'pyparsing==' 'pyparsing>='
-  '';
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Quick (and Easy) DER, a Library for parsing ASN.1";
-    homepage = "https://gitlab.com/arpa2/quick-der/";
-    license = licenses.bsd2;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ leenaars ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8cc0cbc90f96..945ab085d9c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22489,8 +22489,6 @@ with pkgs;
 
   quesoglc = callPackage ../development/libraries/quesoglc { };
 
-  quickder = callPackage ../development/libraries/quickder { };
-
   quickmem = callPackage ../development/libraries/quickmem { };
 
   quicksynergy = callPackage ../applications/misc/quicksynergy { };
