From: "Taha YASSINE" <yassinetaha1997@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] posting: init at 1.10.0
Date: Wed, 10 Jul 2024 00:05:30 +0000
Message-ID: <325971.patch.450aab327215@nixpkgs.nixlore.dev>
In-Reply-To: <325971@nixpkgs.nixlore.dev>
References: <325971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325971/commits/450aab327215d57826375e18fab5f6a9530ced9d
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/posting/package.nix           | 63 +++++++++++++++++++
 .../textual-autocomplete/default.nix          | 39 ++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/po/posting/package.nix
 create mode 100644 pkgs/development/python-modules/textual-autocomplete/default.nix

diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
new file mode 100644
index 000000000000..ae26e67b9d30
--- /dev/null
+++ b/pkgs/by-name/po/posting/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "posting";
+  version = "1.10.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "darrenburns";
+    repo = "posting";
+    rev = "refs/tags/${version}";
+    hash = "sha256-g8SlW7YLz/H5euZZIaNbB+mUqM630HSzVHUoIIZI/1g=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies =
+    with python3Packages;
+    [
+      click
+      click-default-group
+      httpx
+      pydantic
+      pydantic-settings
+      pyperclip
+      python-dotenv
+      pyyaml
+      textual
+      textual-autocomplete
+      xdg-base-dirs
+    ]
+    ++ httpx.optional-dependencies.brotli
+    ++ textual.optional-dependencies.syntax;
+
+  pythonRelaxDeps = true;
+
+  # Fix tests by preventing them from writing to /homeless-shelter.
+  preCheck = "export HOME=$(mktemp -d)";
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    textual-dev
+    jinja2
+    syrupy
+    pytest-xdist
+    pytest-cov
+    pytest-textual-snapshot
+  ];
+
+  pythonImportsCheck = [ "posting" ];
+
+  meta = {
+    description = "Modern API client that lives in your terminal";
+    homepage = "https://github.com/darrenburns/posting";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ taha-yassine ];
+    mainProgram = "posting";
+  };
+}
diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
new file mode 100644
index 000000000000..e354f043e86f
--- /dev/null
+++ b/pkgs/development/python-modules/textual-autocomplete/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  textual,
+  typing-extensions,
+}:
+
+buildPythonPackage {
+  pname = "textual-autocomplete";
+  version = "3.0.0a9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "darrenburns";
+    repo = "textual-autocomplete";
+    rev = "bbacfa91bfd9ff006dab8930a8a3fe4ba46853ab"; # targets `version-two` branch
+    hash = "sha256-m2ATH2BNoVCoEzKb5xxe4KPvUlfrwfE+widRIdApkL8=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    textual
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "textual_autocomplete" ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Easily add autocomplete dropdowns to your Textual apps";
+    homepage = "https://github.com/darrenburns/textual-autocomplete";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ taha-yassine ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39b8b28be828..bc95f432af73 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15223,6 +15223,8 @@ self: super: with self; {
 
   textual = callPackage ../development/python-modules/textual { };
 
+  textual-autocomplete = callPackage ../development/python-modules/textual-autocomplete { };
+
   textual-dev = callPackage ../development/python-modules/textual-dev { };
 
   textual-universal-directorytree = callPackage ../development/python-modules/textual-universal-directorytree { };
