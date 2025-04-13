From: "gauravghodinde" <gauravghodinde@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rexi: init at 1.2.0
Date: Sun, 13 Apr 2025 23:59:49 +0000
Message-ID: <398469.patch.7c11907fdfdd@nixpkgs.nixlore.dev>
In-Reply-To: <398469@nixpkgs.nixlore.dev>
References: <398469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398469/commits/7c11907fdfdd36bf55c80ba374cd595ab8118c83
X-GitHub-Login: gauravghodinde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rexi/package.nix | 47 ++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/re/rexi/package.nix

diff --git a/pkgs/by-name/re/rexi/package.nix b/pkgs/by-name/re/rexi/package.nix
new file mode 100644
index 000000000000..cee0aaf7a501
--- /dev/null
+++ b/pkgs/by-name/re/rexi/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "rexi";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "royreznik";
+    repo = "rexi";
+    tag = "v${version}";
+    hash = "sha256-tag2/QTM6tDCU3qr4e1GqRYAZgpvEgtA+FtR4P7WdiU=";
+  };
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    colorama
+    typer
+    textual
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytest
+    pytest-asyncio
+    pytest-cov
+  ];
+
+  pythonRelaxDeps = [
+    "textual"
+    "typer"
+  ];
+
+  meta = {
+    description = "User-friendly terminal UI to interactively work with regular expressions";
+    homepage = "https://github.com/royreznik/rexi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gauravghodinde ];
+    mainProgram = "rexi";
+  };
+}
