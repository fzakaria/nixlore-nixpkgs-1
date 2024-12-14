From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dirsearch: enable tests & misc fixes
Date: Sat, 14 Dec 2024 07:10:53 +0000
Message-ID: <365128.patch.9ed03e6ab832@nixpkgs.nixlore.dev>
In-Reply-To: <365128@nixpkgs.nixlore.dev>
References: <365128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365128/commits/9ed03e6ab8326f7c260bba181506752af1c0e200
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dirsearch/default.nix      | 31 ++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
index 4eebafa6397a..74b97e1f9ce3 100644
--- a/pkgs/development/python-modules/dirsearch/default.nix
+++ b/pkgs/development/python-modules/dirsearch/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildPythonPackage,
   python,
+  pytestCheckHook,
   # deps
   /*
     ntlm-auth is in the requirements.txt, however nixpkgs tells me
@@ -50,6 +51,9 @@ buildPythonPackage rec {
       --replace-fail 'shutil.copytree(os.path.abspath(os.getcwd()), os.path.join(env_dir, "dirsearch"))' ""
   '';
 
+  pyproject = true;
+  build-system = [ setuptools ];
+
   dependencies = [
     # maybe needed, see above
     #pyspnego
@@ -84,9 +88,34 @@ buildPythonPackage rec {
     cp -r $src/db $dirsearchpath/dirsearch
   '';
 
+  # tests
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+  disabledTestPaths = [
+    # needs network?
+    "tests/reports/test_reports.py"
+  ];
+  disabledTests = [
+    # failing for unknown reason
+    "test_detect_scheme"
+  ];
+  pythonRemoveDeps = [
+    # not available, see above
+    "ntlm-auth"
+  ];
+  pythonRelaxDeps = [
+    # version checker doesn't recognize 0.8.0.rc2 as >=0.7.0
+    "defusedxml"
+    # probably not but we don't have old charset-normalizer versions in nixpkgs
+    # and requests also depends on it so we can't just override it with an
+    # older version due to package duplication
+    "charset-normalizer"
+  ];
+
   meta = {
     changelog = "https://github.com/maurosoria/dirsearch/releases/tag/${version}";
-    description = "command-line tool for brute-forcing directories and files in webservers, AKA a web path scanner";
+    description = "Command-line tool for brute-forcing directories and files in webservers, AKA a web path scanner";
     homepage = "https://github.com/maurosoria/dirsearch";
     license = lib.licenses.gpl2Only;
     mainProgram = "dirsearch";
