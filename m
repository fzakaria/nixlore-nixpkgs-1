From: "Merlin Humml" <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] brei: init at 0.2.4
Date: Wed, 20 Nov 2024 12:55:36 +0000
Message-ID: <357554.patch.389800381191@nixpkgs.nixlore.dev>
In-Reply-To: <357554@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554/commits/389800381191e22aa8ab3d6df343fa2de0a1bd21
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brei/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/br/brei/package.nix

diff --git a/pkgs/by-name/br/brei/package.nix b/pkgs/by-name/br/brei/package.nix
new file mode 100644
index 000000000000..5b5744a72952
--- /dev/null
+++ b/pkgs/by-name/br/brei/package.nix
@@ -0,0 +1,42 @@
+{
+  python3Packages,
+  lib,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "brei";
+  version = "0.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "entangled";
+    repo = "brei";
+    tag = "v${version}";
+    hash = "sha256-6AwveNt+HUc/lRjKhdoxGLee8AqzIUePHfEK46nLuJY=";
+  };
+
+  build-system = [ python3Packages.poetry-core ];
+
+  pythonRelaxDeps = [ "argh" ];
+
+  dependencies = with python3Packages; [
+    rich
+    rich-argparse
+    argh
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    hypothesis
+    pytest-asyncio
+  ];
+
+  meta = src.meta // {
+    description = "Minimal workflow system and alternative to Make";
+    maintainers = with lib.maintainers; [ mgttlinger ];
+    platforms = python3Packages.python.meta.platforms;
+    license = lib.licenses.asl20;
+    mainProgram = "brei";
+  };
+}
