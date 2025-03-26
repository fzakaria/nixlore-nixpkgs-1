From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/22] python313Packages.fastapi-github-oidc: init at 0.3.0
Date: Wed, 26 Mar 2025 01:31:21 +0000
Message-ID: <393261.patch.3d4984b32b48@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/3d4984b32b4843f66653665e4827edd870fb6d81
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog:
https://github.com/atopile/fastapi-github-oidc/releases/tag/0.3.0
---
 .../fastapi-github-oidc/default.nix           | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastapi-github-oidc/default.nix

diff --git a/pkgs/development/python-modules/fastapi-github-oidc/default.nix b/pkgs/development/python-modules/fastapi-github-oidc/default.nix
new file mode 100644
index 000000000000..75614652e872
--- /dev/null
+++ b/pkgs/development/python-modules/fastapi-github-oidc/default.nix
@@ -0,0 +1,55 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
+  fastapi,
+  pyjwt,
+  httpx,
+  requests,
+  pytestCheckHook,
+  lib,
+}:
+buildPythonPackage rec {
+  pname = "fastapi-github-oidc";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "atopile";
+    repo = "fastapi-github-oidc";
+    tag = version;
+    hash = "sha256-FS50++Hy9h0RFrSnc4PbXFPh/1OO0JOaFdIZwoXa86A=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  dependencies = [
+    fastapi
+    pyjwt
+    httpx
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "github_oidc.client"
+    "github_oidc.server"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    "test_with_auth" # calls github api
+  ];
+
+  meta = {
+    description = "FastAPI compatible middleware to authenticate Github OIDC Tokens";
+    homepage = "https://github.com/atopile/fastapi-github-oidc";
+    changelog = "https://github.com/atopile/fastapi-github-oidc/releases/tag/${src.tag}";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 127657c027ec..1fcb02b828be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4963,6 +4963,8 @@ self: super: with self; {
 
   fastapi-cli = callPackage ../development/python-modules/fastapi-cli { };
 
+  fastapi-github-oidc = callPackage ../development/python-modules/fastapi-github-oidc { };
+
   fastapi-mail = callPackage ../development/python-modules/fastapi-mail { };
 
   fastapi-mcp = callPackage ../development/python-modules/fastapi-mcp { };
