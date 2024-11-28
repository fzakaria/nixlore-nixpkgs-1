From: "Alex Chapman" <alex@farfromthere.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python312Packages.mem0ai: init at 0.1.123
Date: Thu, 28 Nov 2024 01:29:29 +0000
Message-ID: <359718.patch.0fa0dfe69b29@nixpkgs.nixlore.dev>
In-Reply-To: <359718@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718/commits/0fa0dfe69b297590cd24591bb8553ac4b8963a22
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mem0ai/default.nix         | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/mem0ai/default.nix

diff --git a/pkgs/development/python-modules/mem0ai/default.nix b/pkgs/development/python-modules/mem0ai/default.nix
new file mode 100644
index 000000000000..d0c65a10571f
--- /dev/null
+++ b/pkgs/development/python-modules/mem0ai/default.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  gitUpdater,
+
+  # build-system
+  poetry-core,
+
+  # propagates
+  qdrant-client,
+  pydantic,
+  openai,
+  posthog,
+  pytz,
+  sqlalchemy,
+
+  # runtime dependencies
+  langchain-community,
+  neo4j,
+  rank-bm25,
+}:
+
+buildPythonPackage rec {
+  pname = "mem0ai";
+  version = "0.1.123";
+
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "mem0ai";
+    repo = "mem0";
+    rev = "refs/tags/${version}";
+    hash = "sha256-/+A2w1HWq2toZOyCMd580p/Nd0rXs1w2eDD5Y3t3nP4=";
+  };
+
+  dependencies = [
+    qdrant-client
+    pydantic
+    openai
+    posthog
+    pytz
+    sqlalchemy
+    langchain-community
+    neo4j
+    rank-bm25
+  ];
+
+  pythonRelaxDeps = [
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
+  # Importing mem0 needs a writeable MEM0_DIR
+  postInstall = ''
+    export MEM0_DIR=$(mktemp -d)
+  '';
+
+  # Import check currently fails when mem0 tries to make a directory in nix's read-only fs.
+  # TODO: set MEM0_DIR env variable before this check; have tried but so far unsuccessful
+  pythonImportsCheck = [ "mem0" ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Mem0 enhances AI assistants and agents with an intelligent memory layer.";
+    downloadPage = "https://github.com/mem0ai/mem0/releases/tag/${version}";
+    homepage = "https://mem0.ai/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ alexchapman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c5e5898dddf9..c4f1771605f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7950,6 +7950,8 @@ self: super: with self; {
 
   melnor-bluetooth = callPackage ../development/python-modules/melnor-bluetooth { };
 
+  mem0ai = callPackage ../development/python-modules/mem0ai { };
+
   memestra = callPackage ../development/python-modules/memestra { };
 
   memory-allocator = callPackage ../development/python-modules/memory-allocator { };
