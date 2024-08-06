From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider: init at 0.47.1
Date: Tue, 06 Aug 2024 12:45:52 +0000
Message-ID: <332721.patch.4fa6e90aeac0@nixpkgs.nixlore.dev>
In-Reply-To: <332721@nixpkgs.nixlore.dev>
References: <332721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332721/commits/4fa6e90aeac097c27534575fc96abd3d53e4348f
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aider/package.nix | 65 +++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ai/aider/package.nix

diff --git a/pkgs/by-name/ai/aider/package.nix b/pkgs/by-name/ai/aider/package.nix
new file mode 100644
index 000000000000..f0102e2332f8
--- /dev/null
+++ b/pkgs/by-name/ai/aider/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  python311Packages,
+  fetchFromGitHub,
+}:
+
+# deps not working with python 3.12 yet
+python311Packages.buildPythonApplication rec {
+  pname = "aider";
+  version = "0.47.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "paul-gauthier";
+    repo = "aider";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-PlkC88/WN4O3QdFGjBEVkl7ateqIS/PRADAK00kXfHU=";
+  };
+
+  build-system = with python311Packages; [
+    setuptools
+    pythonRelaxDepsHook
+  ];
+  pythonRelaxDeps = true;
+
+  dependencies = with python311Packages; [
+    configargparse
+    GitPython
+    jsonschema
+    rich
+    prompt_toolkit
+    backoff
+    pathspec
+    diskcache
+    grep-ast
+    packaging
+    sounddevice
+    soundfile
+    beautifulsoup4
+    pyyaml
+    pillow
+    diff-match-patch
+    pypandoc
+    litellm
+    flake8
+    importlib-resources
+
+    networkx
+    scipy
+    tree-sitter0_21
+    tree-sitter-languages
+    importlib-metadata
+    numpy_1
+  ];
+
+  pythonImportsCheck = [ "aider" ];
+
+  meta = {
+    description = "AI pair programming in your terminal";
+    homepage = "https://aider.chat/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ viraptor ];
+    platforms = platforms.all;
+  };
+}
