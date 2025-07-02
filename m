From: "Aditya Ramanathan" <dev@adityarama.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frescobaldi: 3.3.0 -> 4.0.3
Date: Wed, 02 Jul 2025 21:08:28 +0000
Message-ID: <421911.patch.8d0995edd32e@nixpkgs.nixlore.dev>
In-Reply-To: <421911@nixpkgs.nixlore.dev>
References: <421911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421911/commits/8d0995edd32ecbf515e94f981c182d07139316a1
X-GitHub-Login: theepicviolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frescobaldi/package.nix | 32 +++++++++++++++----------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/fr/frescobaldi/package.nix b/pkgs/by-name/fr/frescobaldi/package.nix
index ae9d3be7ef76..4a49d027e228 100644
--- a/pkgs/by-name/fr/frescobaldi/package.nix
+++ b/pkgs/by-name/fr/frescobaldi/package.nix
@@ -8,35 +8,41 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "frescobaldi";
-  version = "3.3.0";
-  format = "setuptools";
+  version = "4.0.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "wbsoft";
+    owner = "frescobaldi";
     repo = "frescobaldi";
     tag = "v${version}";
-    sha256 = "sha256-Q6ruthNcpjLlYydUetkuTECiCIzu055bw40O8BPGq/A=";
+    hash = "sha256-fTTHhoQJUOYncYkKb9jwp9i0hCoQpClvVlil/A6r8UI=";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     qpageview
     lilypond
-    pygame
+    pyqt6
+    pyqt6-webengine
     python-ly
-    sip4
-    pyqt5
-    poppler-qt5
-    pyqtwebengine
   ];
 
-  nativeBuildInputs = [ python3Packages.pyqtwebengine.wrapQtAppsHook ];
+  build-system = [ python3Packages.hatchling ];
+
+  nativeBuildInputs = with python3Packages; [
+    pyqtwebengine.wrapQtAppsHook
+    tox
+    pygame-ce
+  ];
 
   # Needed because source is fetched from git
   preBuild = ''
-    make -C i18n
-    make -C linux
+    tox -e mo-generate
+    tox -e linux-generate
   '';
 
+  # Needed otherwise hatchling complains that the license has both file and text even though it doesn't
+  postPatch = "sed -i '/license = {text =/d' pyproject.toml";
+
   # no tests in shipped with upstream
   doCheck = false;
 
