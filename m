From: "Robert Richter" <robert.richter@rrcomtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrixzulipbridge: init at 0.4.1
Date: Wed, 28 Aug 2024 15:18:27 +0000
Message-ID: <337953.patch.c897256c1035@nixpkgs.nixlore.dev>
In-Reply-To: <337953@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953/commits/c897256c103525423d4d7484e7a7ad6c4622217f
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/matrix-zulip-bridge/package.nix        | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ma/matrix-zulip-bridge/package.nix

diff --git a/pkgs/by-name/ma/matrix-zulip-bridge/package.nix b/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
new file mode 100644
index 000000000000..89d577665a1a
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-zulip-bridge/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "MatrixZulipBridge";
+  version = "0.4.1";
+  pyproject = true;
+
+  disabled = python3Packages.pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "GearKite";
+    repo = "MatrixZulipBridge";
+    rev = "v${version}";
+    hash = "sha256-5bDqZb8xx5SjThZUSmOcctwo6B15cjkIwA26QNfED2A=";
+  };
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    zulip
+    beautifulsoup4
+    bidict
+    coloredlogs
+    emoji
+    markdownify
+    mautrix
+    python-dotenv
+    ruamel-yaml
+    zulip-emoji-mapping
+  ];
+
+  pythonRelaxDeps = [
+    "bidict"
+    "markdownify"
+    "ruamel-yaml"
+    "zulip-emoji-mapping"
+  ];
+
+  pythonImportsCheck = [
+    "matrixzulipbridge"
+  ];
+
+  meta = {
+    description = "Matrix puppeting appservice bridge for Zulip";
+    homepage = "https://github.com/GearKite/MatrixZulipBridge";
+    changelog = "https://github.com/GearKite/MatrixZulipBridge/releases/tag/v${version}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ robertrichter ];
+    mainProgram = "matrix-zulip-bridge";
+  };
+}
