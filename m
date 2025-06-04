From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mcpm: init at 2.15.0
Date: Wed, 04 Jun 2025 03:23:33 +0000
Message-ID: <413778.patch.06fc7294df6c@nixpkgs.nixlore.dev>
In-Reply-To: <413778@nixpkgs.nixlore.dev>
References: <413778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413778/commits/06fc7294df6c09cbf2bed83cc576a2c076dc1d48
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package v2 against nixpkgs' fastmcp 3.4 (relaxed from the upstream pin
of 2.13.0): the APIs mcpm uses (FastMCP.as_proxy, MCPConfig, middleware,
get_http_headers) are unchanged in 3.x. Verified via pythonImportsCheck
on mcpm.cli (imports the whole command graph) plus a runtime smoke test
assembling a proxy with MCPM middleware.
---
 pkgs/by-name/mc/mcpm/package.nix | 70 ++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcpm/package.nix

diff --git a/pkgs/by-name/mc/mcpm/package.nix b/pkgs/by-name/mc/mcpm/package.nix
new file mode 100644
index 000000000000..896d9388703f
--- /dev/null
+++ b/pkgs/by-name/mc/mcpm/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "mcpm";
+  version = "2.15.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pathintegral-institute";
+    repo = "mcpm.sh";
+    tag = "v${version}";
+    hash = "sha256-969MuoEgUvPc5GWNCCctqf7gKYYjXIpX61+X7DatY0Y=";
+  };
+
+  # mcpm.cli creates its config directories at import time.
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    click
+    rich
+    rich-click
+    requests
+    pydantic
+    mcp
+    fastmcp
+    ruamel-yaml
+    watchfiles
+    duckdb
+    psutil
+    prompt-toolkit
+    deprecated
+    inquirerpy
+    rich-gradient
+    tomli
+    tomli-w
+    jsonschema
+  ];
+
+  # Upstream pins pydantic <2.12.0 and fastmcp ==2.13.0, but the APIs mcpm
+  # uses (FastMCP.as_proxy, MCPConfig, middleware, get_http_headers) are
+  # unchanged in fastmcp 3.x, and pydantic 2.13 works fine.
+  pythonRelaxDeps = [
+    "pydantic"
+    "fastmcp"
+  ];
+
+  # mcpm.cli eagerly imports the whole command graph, including the
+  # fastmcp integration modules, so this guards the fastmcp 3.x compat.
+  pythonImportsCheck = [ "mcpm.cli" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Package manager for Model Context Protocol (MCP) servers";
+    homepage = "https://mcpm.sh";
+    changelog = "https://github.com/pathintegral-institute/mcpm.sh/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.luochen1990 ];
+    mainProgram = "mcpm";
+  };
+}
