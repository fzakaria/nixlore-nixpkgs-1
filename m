From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] openllm: move to top-level
Date: Sat, 24 Aug 2024 02:48:02 +0000
Message-ID: <336924.patch.77707d800f2f@nixpkgs.nixlore.dev>
In-Reply-To: <336924@nixpkgs.nixlore.dev>
References: <336924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336924/commits/77707d800f2f37f2ab075c6c7439891f5d897f56
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openllm/package.nix           | 76 ++++++++++++++++++
 .../python-modules/openllm/default.nix        | 77 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 77 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/op/openllm/package.nix
 delete mode 100644 pkgs/development/python-modules/openllm/default.nix

diff --git a/pkgs/by-name/op/openllm/package.nix b/pkgs/by-name/op/openllm/package.nix
new file mode 100644
index 000000000000..f25286d4608b
--- /dev/null
+++ b/pkgs/by-name/op/openllm/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = _: super: {
+      cattrs = super.cattrs.overridePythonAttrs (oldAttrs: rec {
+        version = "23.1.2";
+        build-system = [ super.poetry-core ];
+        src = oldAttrs.src.override {
+          rev = "refs/tags/v${version}";
+          hash = "sha256-YO4Clbo5fmXbysxwwM2qCHJwO5KwDC05VctRVFruJcw=";
+        };
+      });
+    };
+  };
+in
+
+python.pkgs.buildPythonApplication rec {
+  pname = "openllm";
+  version = "0.6.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bentoml";
+    repo = "openllm";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-4KIpe6KjbBDDUj0IjzSccxjgZyBoaUVIQJYk1+W01Vo=";
+  };
+
+  pythonRemoveDeps = [
+    "pathlib"
+    "pip-requirements-parser"
+  ];
+
+  pythonRelaxDeps = [ "openai" ];
+
+  build-system = with python.pkgs; [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = with python.pkgs; [
+    accelerate
+    bentoml
+    dulwich
+    nvidia-ml-py
+    openai
+    psutil
+    pyaml
+    questionary
+    tabulate
+    typer
+    uv
+  ];
+
+  # no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "openllm" ];
+
+  meta = with lib; {
+    description = "Run any open-source LLMs, such as Llama 3.1, Gemma, as OpenAI compatible API endpoint in the cloud";
+    homepage = "https://github.com/bentoml/OpenLLM";
+    changelog = "https://github.com/bentoml/OpenLLM/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      happysalada
+      natsukium
+    ];
+    mainProgram = "openllm";
+  };
+}
diff --git a/pkgs/development/python-modules/openllm/default.nix b/pkgs/development/python-modules/openllm/default.nix
deleted file mode 100644
index 2703284c50b7..000000000000
--- a/pkgs/development/python-modules/openllm/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatch-vcs,
-  hatchling,
-  pythonOlder,
-  accelerate,
-  bentoml,
-  dulwich,
-  nvidia-ml-py,
-  openai,
-  psutil,
-  pyaml,
-  questionary,
-  tabulate,
-  typer,
-  uv,
-}:
-
-buildPythonPackage rec {
-  pname = "openllm";
-  version = "0.6.10";
-  pyproject = true;
-
-  disabled = pythonOlder "3.9";
-
-  src = fetchFromGitHub {
-    owner = "bentoml";
-    repo = "openllm";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-4KIpe6KjbBDDUj0IjzSccxjgZyBoaUVIQJYk1+W01Vo=";
-  };
-
-  pythonRemoveDeps = [
-    "pathlib"
-    "pip-requirements-parser"
-  ];
-
-  pythonRelaxDeps = [ "openai" ];
-
-  build-system = [
-    hatch-vcs
-    hatchling
-  ];
-
-  dependencies = [
-    accelerate
-    bentoml
-    dulwich
-    nvidia-ml-py
-    openai
-    psutil
-    pyaml
-    questionary
-    tabulate
-    typer
-    uv
-  ];
-
-  # no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "openllm" ];
-
-  meta = with lib; {
-    description = "Run any open-source LLMs, such as Llama 3.1, Gemma, as OpenAI compatible API endpoint in the cloud";
-    homepage = "https://github.com/bentoml/OpenLLM";
-    changelog = "https://github.com/bentoml/OpenLLM/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      happysalada
-      natsukium
-    ];
-    mainProgram = "openllm";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 7d7be6829f7a..da0bc901b89a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -354,6 +354,7 @@ mapAliases ({
   openai-triton-no-cuda = triton-no-cuda; # added 2024-07-18
   openapi-schema-pydantic = throw "openapi-schema-pydantic has been removed, since it is no longer maintained"; # added 2023-10-30
   opencv3 = throw "opencv3 has been removed as it is obsolete"; # added 2023-10-12
+  openllm = throw "openllm has moved to pkgs.openllm"; # added 2021-12-31
   openllm-client = throw "openllm-client has been removed, since it is abandoned due to a change in philosophy"; # added 2024-08-24
   openllm-core = throw "openllm-core has been removed, since it is abandoned due to a change in philosophy"; # added 2024-08-24
   opsdroid_get_image_size = opsdroid-get-image-size; # added 2023-10-16
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78bc9c313130..74f685c8bc01 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4651,8 +4651,6 @@ self: super: with self; {
 
   oelint-parser = callPackage ../development/python-modules/oelint-parser { };
 
-  openllm = callPackage ../development/python-modules/openllm { };
-
   openstep-parser = callPackage ../development/python-modules/openstep-parser { };
 
   openstep-plist = callPackage ../development/python-modules/openstep-plist { };
