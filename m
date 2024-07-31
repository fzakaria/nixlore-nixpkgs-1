From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] scriv: move to by-name
Date: Wed, 31 Jul 2024 20:35:30 +0000
Message-ID: <331374.patch.a2a6e797ac0a@nixpkgs.nixlore.dev>
In-Reply-To: <331374@nixpkgs.nixlore.dev>
References: <331374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331374/commits/a2a6e797ac0a5b136b93eb4437fd4f3ce4c787c0
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/scriv/default.nix      | 59 -------------------
 pkgs/by-name/sc/scriv/package.nix             | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 59 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/applications/version-management/scriv/default.nix
 create mode 100644 pkgs/by-name/sc/scriv/package.nix

diff --git a/pkgs/applications/version-management/scriv/default.nix b/pkgs/applications/version-management/scriv/default.nix
deleted file mode 100644
index 40038fa796dd..000000000000
--- a/pkgs/applications/version-management/scriv/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib
-, python3
-, fetchPypi
-, pandoc
-, git
-, scriv
-, testers
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "scriv";
-  version = "1.5.1";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-MK6f+NFE+ODPOUxOHTeVQvGzgjdnZClVtU7EDcALMrY=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    attrs
-    click
-    click-log
-    jinja2
-    markdown-it-py
-    requests
-  ] ++ lib.optionals (python3.pythonOlder "3.11") [
-    tomli
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-    coverage
-    freezegun
-    pudb
-    pytest-mock
-    responses
-    pyyaml
-
-    pandoc
-    git
-  ];
-  disabledTests = [
-    # assumes we have checked out the full repo (including remotes)
-    "test_real_get_github_repos"
-  ];
-
-  passthru.tests = {
-    version = testers.testVersion { package = scriv; };
-  };
-
-  meta = {
-    description = "Command-line tool for helping developers maintain useful changelogs";
-    homepage = "https://github.com/nedbat/scriv";
-    changelog = "https://github.com/nedbat/scriv/releases/tag/${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ amesgen ];
-    mainProgram = "scriv";
-  };
-}
diff --git a/pkgs/by-name/sc/scriv/package.nix b/pkgs/by-name/sc/scriv/package.nix
new file mode 100644
index 000000000000..40038fa796dd
--- /dev/null
+++ b/pkgs/by-name/sc/scriv/package.nix
@@ -0,0 +1,59 @@
+{ lib
+, python3
+, fetchPypi
+, pandoc
+, git
+, scriv
+, testers
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "scriv";
+  version = "1.5.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-MK6f+NFE+ODPOUxOHTeVQvGzgjdnZClVtU7EDcALMrY=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    attrs
+    click
+    click-log
+    jinja2
+    markdown-it-py
+    requests
+  ] ++ lib.optionals (python3.pythonOlder "3.11") [
+    tomli
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+    coverage
+    freezegun
+    pudb
+    pytest-mock
+    responses
+    pyyaml
+
+    pandoc
+    git
+  ];
+  disabledTests = [
+    # assumes we have checked out the full repo (including remotes)
+    "test_real_get_github_repos"
+  ];
+
+  passthru.tests = {
+    version = testers.testVersion { package = scriv; };
+  };
+
+  meta = {
+    description = "Command-line tool for helping developers maintain useful changelogs";
+    homepage = "https://github.com/nedbat/scriv";
+    changelog = "https://github.com/nedbat/scriv/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ amesgen ];
+    mainProgram = "scriv";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c47365e3d0a8..794f5f2be7c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2983,8 +2983,6 @@ with pkgs;
 
   sakura = callPackage ../applications/terminal-emulators/sakura { };
 
-  scriv = callPackage ../applications/version-management/scriv { };
-
   st = callPackage ../applications/terminal-emulators/st {
     conf = config.st.conf or null;
     patches = config.st.patches or [];
