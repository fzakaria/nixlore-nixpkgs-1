From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffq: init at 0.3.0
Date: Wed, 25 Sep 2024 19:42:04 +0000
Message-ID: <344512.patch.cd37d443cef6@nixpkgs.nixlore.dev>
In-Reply-To: <344512@nixpkgs.nixlore.dev>
References: <344512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344512/commits/cd37d443cef6368261dbf68e24f9542b7b0f1a0e
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffq/package.nix | 42 +++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ff/ffq/package.nix

diff --git a/pkgs/by-name/ff/ffq/package.nix b/pkgs/by-name/ff/ffq/package.nix
new file mode 100644
index 000000000000..9cf8400eddbb
--- /dev/null
+++ b/pkgs/by-name/ff/ffq/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3,
+  fetchPypi,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "ffq";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "ffq";
+    hash = "sha256-JHsdolCQUZcI44EfhJphLFbNtB7aeEUABJCZLQodmLY=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    beautifulsoup4
+    frozendict
+    lxml
+    requests
+  ];
+
+  pythonImportsCheck = [
+    "ffq"
+  ];
+
+  meta = {
+    description = "CLI tool to find sequencing data";
+    longDescription = "A command line tool that makes it easier to find sequencing data from SRA / GEO / ENCODE / ENA / EBI-EMBL / DDBJ / Biosample";
+    homepage = "https://github.com/pachterlab/ffq";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ByteSudoer ];
+    mainProgram = "ffq";
+  };
+}
