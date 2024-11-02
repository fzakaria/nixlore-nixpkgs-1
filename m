From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python312Packages.marko: init at 2.1.2
Date: Sat, 02 Nov 2024 17:54:00 +0000
Message-ID: <353183.patch.e19c00073baf@nixpkgs.nixlore.dev>
In-Reply-To: <353183@nixpkgs.nixlore.dev>
References: <353183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353183/commits/e19c00073baf15a764573d20366532b563751021
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/marko/default.nix          | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/marko/default.nix

diff --git a/pkgs/development/python-modules/marko/default.nix b/pkgs/development/python-modules/marko/default.nix
new file mode 100644
index 000000000000..d5aaf83d76c0
--- /dev/null
+++ b/pkgs/development/python-modules/marko/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pdm-backend,
+  pygments,
+  objprint,
+  python-slugify,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "marko";
+  version = "2.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "frostming";
+    repo = "marko";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-KqdBYmlVs00atXy7MSsriRBnL7w13io2oFZ0IyJ2Om4=";
+  };
+
+  build-system = [
+    pdm-backend
+  ];
+
+  optional-dependencies = {
+    codehilite = [
+      pygments
+    ];
+    repr = [
+      objprint
+    ];
+    toc = [
+      python-slugify
+    ];
+  };
+
+  pythonImportsCheck = [
+    "marko"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ] ++ optional-dependencies.toc ++ optional-dependencies.codehilite;
+
+  meta = {
+    changelog = "https://github.com/frostming/marko/blob/${src.rev}/CHANGELOG.md";
+    description = "Markdown parser with high extensibility";
+    homepage = "https://github.com/frostming/marko";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f5ff04fc456a..8c3a6c28512f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7733,6 +7733,8 @@ self: super: with self; {
 
   markdownify  = callPackage ../development/python-modules/markdownify { };
 
+  marko = callPackage ../development/python-modules/marko { };
+
   markupsafe = callPackage ../development/python-modules/markupsafe { };
 
   markuppy = callPackage ../development/python-modules/markuppy { };
