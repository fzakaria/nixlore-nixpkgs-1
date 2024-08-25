From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytr: init at 0.2.2
Date: Sun, 25 Aug 2024 19:26:25 +0000
Message-ID: <337317.patch.23e610bddc6e@nixpkgs.nixlore.dev>
In-Reply-To: <337317@nixpkgs.nixlore.dev>
References: <337317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337317/commits/23e610bddc6e0f2d3bc8bcfc97172d1ecd99d716
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pytr/package.nix | 59 ++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/py/pytr/package.nix

diff --git a/pkgs/by-name/py/pytr/package.nix b/pkgs/by-name/py/pytr/package.nix
new file mode 100644
index 000000000000..0afe8ad3bc44
--- /dev/null
+++ b/pkgs/by-name/py/pytr/package.nix
@@ -0,0 +1,59 @@
+{
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pytr";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pytr-org";
+    repo = "pytr";
+    rev = "refs/tags/${version}";
+    hash = "sha256-0ekUpkuyT0TB2YQi7CUMwosLI2tR0owJE2XQBaiy8Iw=";
+  };
+
+  build-system = with python3Packages; [
+    babel
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    babel
+    certifi
+    coloredlogs
+    ecdsa
+    packaging
+    pathvalidate
+    pygments
+    requests-futures
+    shtab
+    websockets
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd pytr \
+      --bash <($out/bin/pytr completion bash) \
+      --zsh <($out/bin/pytr completion zsh)
+  '';
+
+  nativeCheckInputs = [ versionCheckHook ];
+
+  pythonImportsCheck = [ "pytr" ];
+
+  meta = {
+    changelog = "https://github.com/pytr-org/pytr/releases/tag/${version}";
+    description = "Use TradeRepublic in terminal and mass download all documents";
+    homepage = "https://github.com/pytr-org/pytr";
+    license = lib.licenses.mit;
+    mainProgram = "pytr";
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
