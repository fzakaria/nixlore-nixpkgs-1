From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] khal: fix build
Date: Sun, 09 Feb 2025 10:24:57 +0000
Message-ID: <380591.patch.8d5e860a8b53@nixpkgs.nixlore.dev>
In-Reply-To: <380591@nixpkgs.nixlore.dev>
References: <380591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380591/commits/8d5e860a8b535745d64e43b9596c9a6eac3ff916
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #380562
---
 pkgs/by-name/kh/khal/intersphinx.patch | 20 ++++++++++++++++++++
 pkgs/by-name/kh/khal/package.nix       |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/kh/khal/intersphinx.patch

diff --git a/pkgs/by-name/kh/khal/intersphinx.patch b/pkgs/by-name/kh/khal/intersphinx.patch
new file mode 100644
index 000000000000..e3dbb3ad5286
--- /dev/null
+++ b/pkgs/by-name/kh/khal/intersphinx.patch
@@ -0,0 +1,20 @@
+From bab4648d4b8b33e401c60e5783f7eddbc16a96f6 Mon Sep 17 00:00:00 2001
+From: Martin Stone <martin@d7415.co.uk>
+Date: Thu, 31 Oct 2024 14:43:22 +0000
+Subject: [PATCH] Replace intersphinx_mapping format removed in Sphinx 8.0.0
+
+Fixes #1356
+---
+ doc/source/conf.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/doc/source/conf.py b/doc/source/conf.py
+index 2809221fb..6563ea98e 100644
+--- a/doc/source/conf.py
++++ b/doc/source/conf.py
+@@ -309,4 +309,4 @@ def write_section(specsection, secname, key, comment, output):
+ 
+ 
+ # Example configuration for intersphinx: refer to the Python standard library.
+-intersphinx_mapping = {'http://docs.python.org/': None}
++intersphinx_mapping = {'python': ('https://docs.python.org/3', None)}
diff --git a/pkgs/by-name/kh/khal/package.nix b/pkgs/by-name/kh/khal/package.nix
index b4151a9c5095..e3e6f533eb1b 100644
--- a/pkgs/by-name/kh/khal/package.nix
+++ b/pkgs/by-name/kh/khal/package.nix
@@ -41,6 +41,8 @@ python.pkgs.buildPythonApplication rec {
     hash = "sha256-YP2kQ/qXPDwvFvlHf+A2Ymvk49dmt5tAnTaOhrOV92M=";
   };
 
+  patches = [ ./intersphinx.patch ];
+
   build-system = with python.pkgs; [
     setuptools
     setuptools-scm
