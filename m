From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.open-interpreter: init at 0.2.0
Date: Wed, 17 Jan 2024 20:46:12 +0000
Message-ID: <281627.patch.25649226651b@nixpkgs.nixlore.dev>
In-Reply-To: <281627@nixpkgs.nixlore.dev>
References: <281627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281627/commits/25649226651bd2451baaacc9c97be2602065f20a
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../open-interpreter/default.nix              | 94 +++++++++++++++++++
 pkgs/tools/llm/open-interpreter/default.nix   | 71 --------------
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 97 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/development/python-modules/open-interpreter/default.nix
 delete mode 100644 pkgs/tools/llm/open-interpreter/default.nix

diff --git a/pkgs/development/python-modules/open-interpreter/default.nix b/pkgs/development/python-modules/open-interpreter/default.nix
new file mode 100644
index 000000000000..2f256aa32701
--- /dev/null
+++ b/pkgs/development/python-modules/open-interpreter/default.nix
@@ -0,0 +1,94 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, pythonOlder
+, pythonRelaxDepsHook
+, poetry-core
+
+, appdirs
+, astor
+, inquirer
+, litellm
+, pyyaml
+, rich
+, six
+, tiktoken
+, tokentrim
+, wget
+, psutil
+, html2image
+, ipykernel
+, jupyter-client
+, matplotlib
+, toml
+, posthog
+, openai
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "open-interpreter";
+  version = "0.2.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "KillianLucas";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-XeJ6cADtyXtqoTXwYJu+i9d3NYbJCLpYOeZYmdImtwI=";
+  };
+
+  # Remove unused dependency
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace 'git-python = "^1.0.3"' ""
+  '';
+
+  pythonRelaxDeps = [
+    "tiktoken"
+  ];
+
+  nativeBuildInputs = [
+    poetry-core
+    pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = [
+    appdirs
+    astor
+    inquirer
+    litellm
+    pyyaml
+    rich
+    six
+    tiktoken
+    tokentrim
+    wget
+    psutil
+    html2image
+    ipykernel
+    jupyter-client
+    matplotlib
+    toml
+    posthog
+    openai
+
+    # Not explicitly in pyproject.toml but required due to use of `pkgs_resources`
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "interpreter" ];
+
+  # Most tests required network access
+  doCheck = false;
+
+  meta = with lib; {
+    description = "OpenAI's Code Interpreter in your terminal, running locally";
+    homepage = "https://github.com/KillianLucas/open-interpreter";
+    license = licenses.mit;
+    changelog = "https://github.com/KillianLucas/open-interpreter/releases/tag/v${version}";
+    maintainers = with maintainers; [ happysalada ];
+    mainProgram = "interpreter";
+  };
+}
diff --git a/pkgs/tools/llm/open-interpreter/default.nix b/pkgs/tools/llm/open-interpreter/default.nix
deleted file mode 100644
index ced3141006fc..000000000000
--- a/pkgs/tools/llm/open-interpreter/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{ lib
-, python3
-, fetchFromGitHub
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "open-interpreter";
-  version = "0.2.0";
-  pyproject = true;
-
-  disabled = python3.pkgs.pythonOlder "3.9";
-
-  src = fetchFromGitHub {
-    owner = "KillianLucas";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-XeJ6cADtyXtqoTXwYJu+i9d3NYbJCLpYOeZYmdImtwI=";
-  };
-
-  # Remove unused dependency
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace 'git-python = "^1.0.3"' ""
-  '';
-
-  pythonRelaxDeps = [
-    "tiktoken"
-  ];
-
-  nativeBuildInputs = [
-    python3.pkgs.poetry-core
-    python3.pkgs.pythonRelaxDepsHook
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    appdirs
-    astor
-    inquirer
-    litellm
-    pyyaml
-    rich
-    six
-    tiktoken
-    tokentrim
-    wget
-    psutil
-    html2image
-    ipykernel
-    jupyter-client
-    matplotlib
-    toml
-    posthog
-    openai
-
-    # Not explicitly in pyproject.toml but required due to use of `pkgs_resources`
-    setuptools
-  ];
-
-  pythonImportsCheck = [ "interpreter" ];
-
-  # Most tests required network access
-  doCheck = false;
-
-  meta = with lib; {
-    description = "OpenAI's Code Interpreter in your terminal, running locally";
-    homepage = "https://github.com/KillianLucas/open-interpreter";
-    license = licenses.mit;
-    changelog = "https://github.com/KillianLucas/open-interpreter/releases/tag/v${version}";
-    maintainers = with maintainers; [ happysalada ];
-    mainProgram = "interpreter";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f18b99caaed..866b0d483e56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11587,7 +11587,7 @@ with pkgs;
 
   open-ecard = callPackage ../tools/security/open-ecard { };
 
-  open-interpreter = callPackage ../tools/llm/open-interpreter { };
+  open-interpreter = with python3Packages; toPythonApplication open-interpreter;
 
   openjade = callPackage ../tools/text/sgml/openjade { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 314fd3f8ff8f..9ddfadf07d4a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8657,6 +8657,8 @@ self: super: with self; {
 
   open-garage = callPackage ../development/python-modules/open-garage { };
 
+  open-interpreter = callPackage ../development/python-modules/open-interpreter { };
+
   open-meteo = callPackage ../development/python-modules/open-meteo { };
 
   openai-triton = callPackage ../development/python-modules/openai-triton {
