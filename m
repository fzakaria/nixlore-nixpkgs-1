From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.semchunk: init at 3.0.1
Date: Wed, 05 Feb 2025 14:32:10 +0000
Message-ID: <379628.patch.4f7ec251f4c5@nixpkgs.nixlore.dev>
In-Reply-To: <379628@nixpkgs.nixlore.dev>
References: <379628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379628/commits/4f7ec251f4c53832ab9dadcfbf54ac288d2a3b80
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../python-modules/semchunk/default.nix       | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/semchunk/default.nix

diff --git a/pkgs/development/python-modules/semchunk/default.nix b/pkgs/development/python-modules/semchunk/default.nix
new file mode 100644
index 000000000000..7d82a6b0fda4
--- /dev/null
+++ b/pkgs/development/python-modules/semchunk/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  mpire,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "semchunk";
+  version = "3.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-UP9nHLHGYNZm5eXHfNufDYhd9pPvrmp3HcVUFAjcAZw=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    mpire
+    tqdm
+  ];
+
+  pythonImportsCheck = [
+    "semchunk"
+  ];
+
+  meta = {
+    description = "A fast, lightweight and easy-to-use Python library for splitting text into semantically meaningful chunks";
+    homepage = "https://pypi.org/project/semchunk/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ booxter ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7905858c8e9..7c3c4089b8c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14765,6 +14765,8 @@ self: super: with self; {
 
   semantic-version = callPackage ../development/python-modules/semantic-version { };
 
+  semchunk = callPackage ../development/python-modules/semchunk { };
+
   semgrep = callPackage ../development/python-modules/semgrep {
     semgrep-core = callPackage ../development/python-modules/semgrep/semgrep-core.nix { };
   };
