From: "Benjamin Hajdukiewicz" <70604257+katanallama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] include stopwords file
Date: Thu, 11 Apr 2024 13:00:44 +0000
Message-ID: <303350.patch.64c3a34c385a@nixpkgs.nixlore.dev>
In-Reply-To: <303350@nixpkgs.nixlore.dev>
References: <303350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303350/commits/64c3a34c385aa6ed61eeec933c778bc875743774
X-GitHub-Login: katanallama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wordcloud/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wordcloud/default.nix b/pkgs/development/python-modules/wordcloud/default.nix
index a2d0fbb68450..2b3cf2cc0271 100644
--- a/pkgs/development/python-modules/wordcloud/default.nix
+++ b/pkgs/development/python-modules/wordcloud/default.nix
@@ -3,11 +3,12 @@
 , cython
 , fetchFromGitHub
 , matplotlib
-, mock
 , numpy
 , pillow
 , pytestCheckHook
 , pythonOlder
+, setuptools-scm
+, python
 }:
 
 buildPythonPackage rec {
@@ -26,11 +27,12 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.cfg \
-      --replace " --cov --cov-report xml --tb=short" ""
+      --replace-warn " --cov --cov-report xml --tb=short" ""
   '';
 
   nativeBuildInputs = [
     cython
+    setuptools-scm
   ];
 
   propagatedBuildInputs = [
@@ -40,10 +42,13 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    mock
     pytestCheckHook
   ];
 
+  postInstall = ''
+    cp ${src}/wordcloud/stopwords $out/${python.sitePackages}/wordcloud/stopwords
+  '';
+
   preCheck = ''
     cd test
   '';
