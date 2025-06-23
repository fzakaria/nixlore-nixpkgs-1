From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] quodlibet: 4.6.0-unstable-2024-08-08 -> 4.7.1
Date: Mon, 23 Jun 2025 10:38:16 +0000
Message-ID: <419217.patch.c9bd45f6dc65@nixpkgs.nixlore.dev>
In-Reply-To: <419217@nixpkgs.nixlore.dev>
References: <419217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419217/commits/c9bd45f6dc65f0005f9632d3bc367b82e9ce3f41
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/quodlibet/default.nix | 18 ++++++++++-----
 .../fix-gdist-python-3.12-and-newer.patch     | 23 +++++++++++++++++++
 .../quodlibet/fix-gdist-python-3.12.patch     | 23 -------------------
 3 files changed, 35 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/applications/audio/quodlibet/fix-gdist-python-3.12-and-newer.patch
 delete mode 100644 pkgs/applications/audio/quodlibet/fix-gdist-python-3.12.patch

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index ee2b4f8a842b..bca4a6e28452 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -43,10 +43,9 @@
   python3,
   xvfb-run,
 }:
-
-python3.pkgs.buildPythonApplication {
+python3.pkgs.buildPythonApplication rec {
   pname = "quodlibet${tag}";
-  version = "4.6.0-unstable-2024-08-08";
+  version = "4.7.1";
   pyproject = true;
 
   outputs = [
@@ -57,14 +56,21 @@ python3.pkgs.buildPythonApplication {
   src = fetchFromGitHub {
     owner = "quodlibet";
     repo = "quodlibet";
-    rev = "3dcf31dfc8db9806d1f73a47fdabc950d35ded1d";
-    hash = "sha256-8qWuxTvMF6ksDkbZ6wRLPCJK1cSqgGMPac/ht6qVpnA=";
+    tag = "release-${version}";
+    hash = "sha256-xr3c1e4tjw2YHuKbvNeUPBIFdHEcpztqXjHVDSSxYlo=";
   };
 
-  patches = [ ./fix-gdist-python-3.12.patch ];
+  # Fix "E   ModuleNotFoundError: No module named 'distutils'" in Python 3.12 or newer
+  patches = [ ./fix-gdist-python-3.12-and-newer.patch ];
 
   build-system = [ python3.pkgs.setuptools ];
 
+  postPatch = ''
+    # Fix "FileExistsError: File already exists: /nix/store/<...>-quodlibet-4.7.1/bin/quodlibet"
+    substituteInPlace pyproject.toml \
+      --replace-fail 'quodlibet = "quodlibet.main:main"' ""
+  '';
+
   nativeBuildInputs =
     [
       gettext
diff --git a/pkgs/applications/audio/quodlibet/fix-gdist-python-3.12-and-newer.patch b/pkgs/applications/audio/quodlibet/fix-gdist-python-3.12-and-newer.patch
new file mode 100644
index 000000000000..a9dc7b7f6699
--- /dev/null
+++ b/pkgs/applications/audio/quodlibet/fix-gdist-python-3.12-and-newer.patch
@@ -0,0 +1,23 @@
+From b3980cf4c8766815e4c13ee1695cebfbf473a2e6 Mon Sep 17 00:00:00 2001
+From: Pavel Sobolev <contact@paveloom.dev>
+Date: Sun, 14 Jul 2024 11:30:11 +0300
+Subject: [PATCH] Import `setuptools` before importing `distutils`.
+
+---
+ gdist/__init__.py | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/gdist/__init__.py b/gdist/__init__.py
+index 71814af49..a54aac653 100644
+--- a/gdist/__init__.py
++++ b/gdist/__init__.py
+@@ -31,6 +31,7 @@ Also supports setuptools but needs to be imported after setuptools
+ (which does some monkey patching)
+ """
+
++import setuptools
+ import sys
+
+ from distutils.core import setup
+--
+2.45.2
\ No newline at end of file
diff --git a/pkgs/applications/audio/quodlibet/fix-gdist-python-3.12.patch b/pkgs/applications/audio/quodlibet/fix-gdist-python-3.12.patch
deleted file mode 100644
index a9dc7b7f6699..000000000000
--- a/pkgs/applications/audio/quodlibet/fix-gdist-python-3.12.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-From b3980cf4c8766815e4c13ee1695cebfbf473a2e6 Mon Sep 17 00:00:00 2001
-From: Pavel Sobolev <contact@paveloom.dev>
-Date: Sun, 14 Jul 2024 11:30:11 +0300
-Subject: [PATCH] Import `setuptools` before importing `distutils`.
-
----
- gdist/__init__.py | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/gdist/__init__.py b/gdist/__init__.py
-index 71814af49..a54aac653 100644
---- a/gdist/__init__.py
-+++ b/gdist/__init__.py
-@@ -31,6 +31,7 @@ Also supports setuptools but needs to be imported after setuptools
- (which does some monkey patching)
- """
-
-+import setuptools
- import sys
-
- from distutils.core import setup
---
-2.45.2
\ No newline at end of file
