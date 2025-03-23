From: "octvs" <octvs@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.selectolax: init at 0.3.28
Date: Sun, 23 Mar 2025 21:37:23 +0000
Message-ID: <392520.patch.c150ed7d27c7@nixpkgs.nixlore.dev>
In-Reply-To: <392520@nixpkgs.nixlore.dev>
References: <392520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392520/commits/c150ed7d27c7b7722c0379de5fae3eea7b54bdd3
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/selectolax/default.nix     | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/selectolax/default.nix

diff --git a/pkgs/development/python-modules/selectolax/default.nix b/pkgs/development/python-modules/selectolax/default.nix
new file mode 100644
index 000000000000..7c1a12047b49
--- /dev/null
+++ b/pkgs/development/python-modules/selectolax/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "selectolax";
+  version = "0.3.28";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-iuPalyYbV77VH6mwPEiJhfbc/y4uREcaqfXiwXzBxFo=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "selectolax" ];
+
+  meta = {
+    description = "Python binding to Modest and Lexbor engines (fast HTML5 parser with CSS selectors).";
+    homepage = "https://github.com/rushter/selectolax";
+    changelog = "https://github.com/rushter/selectolax/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.octvs ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74dd6da8f03a..135f98567c82 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15059,6 +15059,8 @@ self: super: with self; {
     inherit (pkgs) cmake ninja;
   };
 
+  selectolax = callPackage ../development/python-modules/selectolax { };
+
   selenium = callPackage ../development/python-modules/selenium { };
 
   selenium-wire = callPackage ../development/python-modules/selenium-wire { };
