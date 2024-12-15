From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mcdreforged: move to python-modules
Date: Sun, 15 Dec 2024 13:51:20 +0000
Message-ID: <365373.patch.9971588613b5@nixpkgs.nixlore.dev>
In-Reply-To: <365373@nixpkgs.nixlore.dev>
References: <365373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365373/commits/9971588613b5302e677068aeaa8cb5bc222b34ce
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcdreforged/package.nix       | 52 +--------------
 .../python-modules/mcdreforged/default.nix    | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 67 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/development/python-modules/mcdreforged/default.nix

diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
index db9e9d6d98ed..77c4811a8ec0 100644
--- a/pkgs/by-name/mc/mcdreforged/package.nix
+++ b/pkgs/by-name/mc/mcdreforged/package.nix
@@ -1,51 +1 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-  testers,
-  mcdreforged,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "mcdreforged";
-  version = "2.14.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "MCDReforged";
-    repo = "MCDReforged";
-    tag = "v${version}";
-    hash = "sha256-4podJ3InBnNc+t4BpCQrg2QbJ9ZJr5fmroXyzo7JrZw=";
-  };
-
-  build-system = [ python3.pkgs.setuptools ];
-
-  dependencies = with python3.pkgs; [
-    colorama
-    colorlog
-    packaging
-    parse
-    prompt-toolkit
-    psutil
-    requests
-    resolvelib
-    ruamel-yaml
-    typing-extensions
-    pathspec
-  ];
-
-  nativeCheckInputs = [ python3.pkgs.pytestCheckHook ];
-
-  passthru.tests = {
-    version = testers.testVersion { package = mcdreforged; };
-  };
-
-  meta = {
-    description = "Rewritten version of MCDaemon, a python tool to control your Minecraft server";
-    homepage = "https://mcdreforged.com";
-    changelog = "https://github.com/MCDReforged/MCDReforged/releases/tag/v${version}";
-    license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [ moraxyc ];
-    mainProgram = "mcdreforged";
-  };
-}
+{ python3Packages }: with python3Packages; toPythonApplication mcdreforged
diff --git a/pkgs/development/python-modules/mcdreforged/default.nix b/pkgs/development/python-modules/mcdreforged/default.nix
new file mode 100644
index 000000000000..c9a59aa95b56
--- /dev/null
+++ b/pkgs/development/python-modules/mcdreforged/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  colorama,
+  colorlog,
+  packaging,
+  parse,
+  prompt-toolkit,
+  psutil,
+  requests,
+  resolvelib,
+  ruamel-yaml,
+  typing-extensions,
+  pathspec,
+  pytestCheckHook,
+  testers,
+  mcdreforged,
+}:
+
+buildPythonPackage rec {
+  pname = "mcdreforged";
+  version = "2.14.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MCDReforged";
+    repo = "MCDReforged";
+    tag = "v${version}";
+    hash = "sha256-4podJ3InBnNc+t4BpCQrg2QbJ9ZJr5fmroXyzo7JrZw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colorama
+    colorlog
+    packaging
+    parse
+    prompt-toolkit
+    psutil
+    requests
+    resolvelib
+    ruamel-yaml
+    typing-extensions
+    pathspec
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  passthru.tests = {
+    version = testers.testVersion { package = mcdreforged; };
+  };
+
+  meta = {
+    description = "Rewritten version of MCDaemon, a python tool to control your Minecraft server";
+    homepage = "https://mcdreforged.com";
+    changelog = "https://github.com/MCDReforged/MCDReforged/releases/tag/v${version}";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    mainProgram = "mcdreforged";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 35ec6d5d5012..4139f14e6b22 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7994,6 +7994,8 @@ self: super: with self; {
 
   mccabe = callPackage ../development/python-modules/mccabe { };
 
+  mcdreforged = callPackage ../development/python-modules/mcdreforged { };
+
   mcstatus = callPackage ../development/python-modules/mcstatus { };
 
   mcuuid = callPackage ../development/python-modules/mcuuid { };
