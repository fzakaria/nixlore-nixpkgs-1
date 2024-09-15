From: "Mikkel Jeppesen" <2756925+Duckle29@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wolframalpha: init at 5.1.3
Date: Sun, 15 Sep 2024 17:13:38 +0000
Message-ID: <342110.patch.bbda2abc320f@nixpkgs.nixlore.dev>
In-Reply-To: <342110@nixpkgs.nixlore.dev>
References: <342110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342110/commits/bbda2abc320f6f3a89b47731aa91f278107c14f9
X-GitHub-Login: Duckle29
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 .../python-modules/wolframalpha/default.nix   | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/wolframalpha/default.nix

diff --git a/pkgs/development/python-modules/wolframalpha/default.nix b/pkgs/development/python-modules/wolframalpha/default.nix
new file mode 100644
index 000000000000..c81566eacc6d
--- /dev/null
+++ b/pkgs/development/python-modules/wolframalpha/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # Build system
+  setuptools,
+  setuptools-scm,
+
+  # Package dependencies
+  jaraco-context,
+  more-itertools,
+  xmltodict,
+  httpx,
+  multidict,
+}:
+
+buildPythonPackage rec {
+  pname = "wolframalpha";
+  version = "5.1.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ViJu/soPVazsXhfdL2U3oXjQv0/uxN8GFRZeKWi7Sbg=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    jaraco-context
+    more-itertools
+    xmltodict
+    httpx
+    multidict
+  ];
+
+  doCheck = false;
+  pythonImportsCheck = [ "wolframalpha" ];
+  meta = {
+    changelog = "https://github.com/jaraco/wolframalpha/releases/tag/v${version}";
+    homepage = "https://github.com/jaraco/wolframalpha";
+    description = "Python Client for the Wolfram|Alpha v2.0 API";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ duckle29 ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 097cdd400a68..1e7494f0fbe6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -31,6 +31,8 @@ self: super: with self; {
 
   abjad = callPackage ../development/python-modules/abjad { };
 
+  wolframalpha = callPackage ../development/python-modules/wolframalpha { };
+
   about-time = callPackage ../development/python-modules/about-time { };
 
   absl-py = callPackage ../development/python-modules/absl-py { };
