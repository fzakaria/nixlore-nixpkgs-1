From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] quodlibet: convert to pyproject
Date: Sat, 13 Jul 2024 21:13:36 +0000
Message-ID: <326924.patch.211dc5b6687d@nixpkgs.nixlore.dev>
In-Reply-To: <326924@nixpkgs.nixlore.dev>
References: <326924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326924/commits/211dc5b6687d765ad636a8914cf14a18d472fb59
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/quodlibet/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index e9b36ce4f990..8ee1b692adc4 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -47,7 +47,7 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "quodlibet${tag}";
   version = "4.6.0";
-  format = "pyproject";
+  pyproject = true;
 
   outputs = [ "out" "doc" ];
 
@@ -58,6 +58,8 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-dkO/CFN7Dk72xhtmcSDcwUciOPMeEjQS2mch+jSfiII=";
   };
 
+  build-system = [ python3.pkgs.setuptools ];
+
   nativeBuildInputs = [
     gettext
     gobject-introspection
@@ -65,7 +67,6 @@ python3.pkgs.buildPythonApplication rec {
   ] ++ (with python3.pkgs; [
     sphinx-rtd-theme
     sphinxHook
-    setuptools
   ]);
 
   buildInputs = [
@@ -93,7 +94,7 @@ python3.pkgs.buildPythonApplication rec {
     gst-plugins-ugly
   ]);
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     feedparser
     gst-python
     mutagen
