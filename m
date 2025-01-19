From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.word2number: init at 1.1
Date: Sun, 19 Jan 2025 18:16:22 +0000
Message-ID: <375125.patch.33f5f7a0e5bc@nixpkgs.nixlore.dev>
In-Reply-To: <375125@nixpkgs.nixlore.dev>
References: <375125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375125/commits/33f5f7a0e5bcc01e0d11ccefbd8456af23e08bef
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../python-modules/word2number/default.nix    | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/word2number/default.nix

diff --git a/pkgs/development/python-modules/word2number/default.nix b/pkgs/development/python-modules/word2number/default.nix
new file mode 100644
index 000000000000..fbfc25cf889f
--- /dev/null
+++ b/pkgs/development/python-modules/word2number/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  future,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "word2number";
+  version = "1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "akshaynagpal";
+    repo = "w2n";
+    tag = version;
+    hash = "sha256-dgHPEfieNDZnP6+YvywvN3ZzmeICav0WMYKkWDSJ/LE=";
+  };
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    future
+  ];
+
+  pythonImportsCheck = [
+    "word2number"
+  ];
+
+  checkPhase = ''
+    ${lib.getExe python} unit_testing.py
+  '';
+
+  meta = {
+    changelog = "https://github.com/akshaynagpal/w2n/releases/tag/${version}";
+    description = "Convert number words (eg. twenty one) to numeric digits (21)";
+    homepage = "http://w2n.readthedocs.io/";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.booxter ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28a3a37924f0..bef5491866bc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18152,6 +18152,8 @@ self: super: with self; {
 
   woodblock = callPackage ../development/python-modules/woodblock { };
 
+  word2number = callPackage ../development/python-modules/word2number { };
+
   wordcloud = callPackage ../development/python-modules/wordcloud { };
 
   wordfreq = callPackage ../development/python-modules/wordfreq { };
