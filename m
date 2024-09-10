From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] route-detect: init at 0.8.0
Date: Tue, 10 Sep 2024 18:00:54 +0000
Message-ID: <341070.patch.fb6b0fc2a79f@nixpkgs.nixlore.dev>
In-Reply-To: <341070@nixpkgs.nixlore.dev>
References: <341070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341070/commits/fb6b0fc2a79f158b0048a7d606daa31ed8e1fe24
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Find authentication (authn) and authorization (authz) security bugs in
web application routes

https://github.com/mschwager/route-detect
---
 pkgs/by-name/ro/route-detect/package.nix | 36 ++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ro/route-detect/package.nix

diff --git a/pkgs/by-name/ro/route-detect/package.nix b/pkgs/by-name/ro/route-detect/package.nix
new file mode 100644
index 000000000000..ce09ce88f3cf
--- /dev/null
+++ b/pkgs/by-name/ro/route-detect/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  semgrep,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "route-detect";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mschwager";
+    repo = "route-detect";
+    rev = "refs/tags/${version}";
+    hash = "sha256-4WkYjAQyteHJTJvSZoSfVUnBvsDQ3TWb5Ttp3uCgvdU=";
+  };
+
+  build-system = with python3.pkgs; [ poetry-core ];
+
+  dependencies = [ semgrep ];
+
+  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "routes" ];
+
+  meta = {
+    description = "Find authentication (authn) and authorization (authz) security bugs in web application routes";
+    homepage = "https://github.com/mschwager/route-detect";
+    changelog = "https://github.com/mschwager/route-detect/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "routes";
+  };
+}
