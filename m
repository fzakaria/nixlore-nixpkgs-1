From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-server-fetch: init at 2025.3.28
Date: Tue, 08 Apr 2025 20:57:19 +0000
Message-ID: <397217.patch.80edb3484cf9@nixpkgs.nixlore.dev>
In-Reply-To: <397217@nixpkgs.nixlore.dev>
References: <397217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397217/commits/80edb3484cf92376e7df16b0ae1581a4e361eade
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mcp-server-fetch/default.nix              | 52 +++++++++++++++++++
 .../mcp-server-fetch/tests/help.nix           | 12 +++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcp-server-fetch/default.nix
 create mode 100644 pkgs/development/python-modules/mcp-server-fetch/tests/help.nix

diff --git a/pkgs/development/python-modules/mcp-server-fetch/default.nix b/pkgs/development/python-modules/mcp-server-fetch/default.nix
new file mode 100644
index 000000000000..fdaecd78e053
--- /dev/null
+++ b/pkgs/development/python-modules/mcp-server-fetch/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  markdownify,
+  mcp,
+  protego,
+  pydantic,
+  readabilipy,
+  requests,
+  callPackage,
+}:
+buildPythonPackage rec {
+  pname = "mcp-server-fetch";
+  version = "2025.3.28";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "modelcontextprotocol";
+    repo = "servers";
+    tag = version;
+    hash = "sha256-6362x1vFLDMvcPNeS91juO/nZB51el48zOamIQrSeZw=";
+  };
+  sourceRoot = "${src.name}/src/fetch";
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    markdownify
+    mcp
+    protego
+    pydantic
+    readabilipy
+    requests
+  ];
+
+  passthru.tests = {
+    help = callPackage ./tests/help.nix { };
+  };
+
+  meta = {
+    description = "Model Context Protocol server providing tools to fetch and convert web content for usage by LLMs";
+    homepage = "https://github.com/modelcontextprotocol/servers/tree/main/src/fetch";
+    changelog = "https://github.com/modelcontextprotocol/servers/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ josh ];
+    mainProgram = "mcp-server-fetch";
+  };
+}
diff --git a/pkgs/development/python-modules/mcp-server-fetch/tests/help.nix b/pkgs/development/python-modules/mcp-server-fetch/tests/help.nix
new file mode 100644
index 000000000000..9de203cd98f0
--- /dev/null
+++ b/pkgs/development/python-modules/mcp-server-fetch/tests/help.nix
@@ -0,0 +1,12 @@
+{
+  runCommand,
+  mcp-server-fetch,
+}:
+runCommand "mcp-server-fetch-help"
+  {
+    nativeBuildInputs = [ mcp-server-fetch ];
+  }
+  ''
+    mcp-server-fetch --help
+    touch "$out"
+  ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0245f230c105..e7b7e70804c0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8512,6 +8512,8 @@ self: super: with self; {
 
   mcp = callPackage ../development/python-modules/mcp { };
 
+  mcp-server-fetch = callPackage ../development/python-modules/mcp-server-fetch { };
+
   mcpadapt = callPackage ../development/python-modules/mcpadapt { };
 
   mcstatus = callPackage ../development/python-modules/mcstatus { };
