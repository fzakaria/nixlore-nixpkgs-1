From: "Alex Chapman" <alex@farfromthere.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python312Packages.embedchain: init at 0.1.123
Date: Thu, 28 Nov 2024 01:29:33 +0000
Message-ID: <359718.patch.751082e0a3dd@nixpkgs.nixlore.dev>
In-Reply-To: <359718@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718/commits/751082e0a3dd7775dd143cc55307e16c3d2cbe8d
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/embedchain/default.nix     | 100 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/development/python-modules/embedchain/default.nix

diff --git a/pkgs/development/python-modules/embedchain/default.nix b/pkgs/development/python-modules/embedchain/default.nix
new file mode 100644
index 000000000000..088ca6c51b22
--- /dev/null
+++ b/pkgs/development/python-modules/embedchain/default.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  python-dotenv,
+  langchain,
+  requests,
+  openai,
+  chromadb,
+  posthog,
+  rich,
+  beautifulsoup4,
+  pypdf,
+  gptcache,
+  pysbd,
+  mem0ai,
+  schema,
+  langchain-openai,
+  sqlalchemy,
+  alembic,
+  langchain-cohere,
+  langchain-community,
+  langsmith,
+
+  # runtime dependencies
+  google-cloud-aiplatform,
+}:
+
+buildPythonPackage rec {
+  pname = "embedchain";
+  version = mem0ai.version;
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = mem0ai.src;
+  sourceRoot = "${src.name}/embedchain";
+
+  dependencies = [
+    python-dotenv
+    langchain
+    requests
+    openai
+    chromadb
+    posthog
+    rich
+    beautifulsoup4
+    pypdf
+    google-cloud-aiplatform
+    gptcache
+    pysbd
+    mem0ai
+    schema
+    langchain-openai
+    sqlalchemy
+    alembic
+    langchain-cohere
+    langchain-community
+    langsmith
+  ];
+
+  pythonRelaxDeps = [
+    "chromadb"
+    "langchain-community"
+  ];
+
+  build-system = [ poetry-core ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  # This is for the import check.
+  # Importing embedchain needs a writable EMBEDCHAIN_CONFIG_DIR,
+  # and also transitively imports mem0, which needs a writable MEM0_DIR.
+  postInstall = ''
+    export EMBEDCHAIN_CONFIG_DIR=$(mktemp -d)
+    export MEM0_DIR=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [ "embedchain" ];
+
+  # Note: We don't need a passthru.updateScript because this package will updated when mem0ai does
+
+  meta = {
+    description = "Embedchain is a RAG framework to create data pipelines. It loads, indexes, retrieves and syncs all the data.";
+    downloadPage = mem0ai.meta.downloadPage;
+    homepage = "https://github.com/mem0ai/mem0/tree/main/embedchain";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ alexchapman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08c5fb0cabfe..650719240f6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4070,6 +4070,8 @@ self: super: with self; {
 
   email-validator = callPackage ../development/python-modules/email-validator { };
 
+  embedchain = callPackage ../development/python-modules/embedchain { };
+
   embedding-reader = callPackage ../development/python-modules/embedding-reader { };
 
   embrace = callPackage ../development/python-modules/embrace { };
