From: "pacaroha" <187338595+pacaroha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poetryPlugins.poetry-plugin-lambda-build: init at 2.1.0
Date: Thu, 29 May 2025 22:48:29 +0000
Message-ID: <412192.patch.789fca0fa034@nixpkgs.nixlore.dev>
In-Reply-To: <412192@nixpkgs.nixlore.dev>
References: <412192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412192/commits/789fca0fa034e90e33c1acc987360130bf45d573
X-GitHub-Login: pacaroha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/package.nix            |  1 +
 .../plugins/poetry-plugin-lambda-build.nix    | 63 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/po/poetry/plugins/poetry-plugin-lambda-build.nix

diff --git a/pkgs/by-name/po/poetry/package.nix b/pkgs/by-name/po/poetry/package.nix
index b17bd307b3dd..6ab0596969e1 100644
--- a/pkgs/by-name/po/poetry/package.nix
+++ b/pkgs/by-name/po/poetry/package.nix
@@ -41,6 +41,7 @@ let
       poetry-plugin-up = callPackage ./plugins/poetry-plugin-up.nix { };
       poetry-plugin-poeblix = callPackage ./plugins/poetry-plugin-poeblix.nix { };
       poetry-plugin-shell = callPackage ./plugins/poetry-plugin-shell.nix { };
+      poetry-plugin-lambda-build = callPackage ./plugins/poetry-plugin-lambda-build.nix { };
     };
 
   # selector is a function mapping pythonPackages to a list of plugins
diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-lambda-build.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-lambda-build.nix
new file mode 100644
index 000000000000..6da9d0948721
--- /dev/null
+++ b/pkgs/by-name/po/poetry/plugins/poetry-plugin-lambda-build.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  docker,
+  poetry-core,
+  pytest-cov,
+  pytestCheckHook,
+  poetry,
+  pip,
+}:
+
+buildPythonPackage rec {
+  pname = "poetry-plugin-lambda-build";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "micmurawski";
+    repo = "poetry-plugin-lambda-build";
+    tag = version;
+    hash = "sha256-i9vFLiuEXTsNhdvSPQQUh2EYwSjlmgRepplf24eddeA=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    docker
+  ];
+
+  nativeCheckInputs = [
+    pytest-cov
+    pytestCheckHook
+    poetry
+    pip
+  ];
+
+  preCheck = ''
+    export POETRY_CACHE_DIR=$TMPDIR/.cache/pypoetry
+    export POETRY_VIRTUALENVS_PATH=$TMPDIR/.cache/pypoetry/virtualenvs
+  '';
+
+  # it's kinda stupid to include this here, but maybe upstream would be open to
+  # including it.
+  postPatch = ''
+    substituteInPlace tests/test_builds.py \
+      --replace 'if platform.system() == "Darwin":' \
+                'if platform.system() == "Darwin" and "USER" in os.environ:'
+  '';
+
+  # I don't know how do get this escaping/quoting stuff to work right with the
+  # newer `pytestFlags` attribute, but this works with pytestFlagsArray:
+  pytestFlagsArray = [
+    "-k 'not container and not docker'"
+  ];
+
+  meta = {
+    description = "Poetry plugin for building packages for serverless functions deployments";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/micmurawski/poetry-plugin-lambda-build/";
+    maintainers = with lib.maintainers; [ pacaroha ];
+  };
+}
