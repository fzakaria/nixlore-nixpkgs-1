From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] r2r: init at 0.2.51
Date: Thu, 11 Jul 2024 02:11:39 +0000
Message-ID: <326237.patch.cf31a7497670@nixpkgs.nixlore.dev>
In-Reply-To: <326237@nixpkgs.nixlore.dev>
References: <326237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326237/commits/cf31a7497670c55afe229951ddfa40b2c879db61
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/r2r/default.nix            | 136 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 140 insertions(+)
 create mode 100644 pkgs/development/python-modules/r2r/default.nix

diff --git a/pkgs/development/python-modules/r2r/default.nix b/pkgs/development/python-modules/r2r/default.nix
new file mode 100644
index 000000000000..96422874f457
--- /dev/null
+++ b/pkgs/development/python-modules/r2r/default.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pythonRelaxDepsHook,
+  poetry-core,
+  setuptools,
+  pydantic,
+  python-multipart,
+  fastapi,
+  fire,
+  gunicorn,
+  requests,
+  types-requests,
+  uvicorn,
+  aiosqlite,
+  asyncpg,
+  redis,
+  beautifulsoup4,
+  openpyxl,
+  markdown,
+  pypdf,
+  python-pptx,
+  python-docx,
+  nest-asyncio,
+  tiktoken,
+  sentence-transformers,
+  vecs,
+  pgvector,
+  litellm,
+  openai,
+  dateutils,
+  fsspec,
+  posthog,
+  sqlalchemy,
+  ollama,
+  neo4j,
+  opencv4,
+  moviepy,
+  ingest-movies ? false,
+}:
+
+buildPythonPackage rec {
+  pname = "r2r";
+  version = "0.2.60";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SciPhi-AI";
+    repo = "R2R";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Da1E+wUb1eAa8BhDnUpMSDVF/gexuPeYA19AOe9MjY8=";
+  };
+
+  build-system = [
+    poetry-core
+    setuptools
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "fastapi"
+    "fire"
+    "fsspec"
+    "gunicorn"
+    "ollama"
+    "redis"
+    "uvicorn"
+  ];
+
+  dependencies =
+    [
+      pydantic
+      python-multipart
+
+      fastapi
+      fire
+      gunicorn
+      requests
+      types-requests
+      uvicorn
+
+      aiosqlite
+      asyncpg
+      redis
+
+      beautifulsoup4
+      openpyxl
+      markdown
+      pypdf
+      python-pptx
+      python-docx
+      nest-asyncio
+
+      tiktoken
+      sentence-transformers
+
+      (vecs.override {
+        pgvector = pgvector.overrideAttrs (oldAttrs: {
+          # older version requied through setup.py
+          version = "0.1.8";
+          src = fetchFromGitHub {
+            owner = "pgvector";
+            repo = "pgvector-python";
+            rev = "refs/tags/v0.1.8";
+            sha256 = "sha256-+0daPPZGVkqfZw0gOZwIl+knL/zZki9fs5kA3dYqPpE=";
+          };
+          nativeCheckInputs = [ ];
+        });
+      })
+
+      litellm
+      openai
+
+      dateutils
+      fsspec
+      posthog
+      sqlalchemy
+      ollama
+      neo4j
+    ]
+    ++ lib.optionals ingest-movies [
+      opencv4
+      moviepy
+    ];
+
+  pythonImportsCheck = [ "r2r" ];
+
+  meta = with lib; {
+    description = "R2R was designed to bridge the gap between local LLM experimentation and scalable, production-ready Retrieval-Augmented Generation";
+    homepage = "https://github.com/SciPhi-AI/R2R";
+    changelog = "https://github.com/SciPhi-AI/R2R/releases/tag/${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ viraptor ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf6cabc3ba7b..c3ba49b23de5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32947,6 +32947,8 @@ with pkgs;
 
   qemacs = callPackage ../applications/editors/qemacs { };
 
+  r2r = with python3Packages; toPythonApplication r2r;
+
   ragnarwm = callPackage ../applications/window-managers/ragnarwm {};
 
   rime-cli = callPackage ../applications/office/rime-cli { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e916695da09b..8a56168936f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13114,6 +13114,8 @@ self: super: with self; {
 
   qmk-dotty-dict = callPackage ../development/python-modules/qmk-dotty-dict { };
 
+  r2r = callPackage ../development/python-modules/r2r { };
+
   r2pipe = callPackage ../development/python-modules/r2pipe { };
 
   rachiopy = callPackage ../development/python-modules/rachiopy { };
