From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toolong: init at 1.4.0
Date: Wed, 17 Jul 2024 04:03:58 +0000
Message-ID: <327803.patch.f5371064183a@nixpkgs.nixlore.dev>
In-Reply-To: <327803@nixpkgs.nixlore.dev>
References: <327803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327803/commits/f5371064183aaf94dbb8619ac4a0e2cf767c2c43
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toolong/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/to/toolong/package.nix

diff --git a/pkgs/by-name/to/toolong/package.nix b/pkgs/by-name/to/toolong/package.nix
new file mode 100644
index 000000000000..264aa4f7dfaf
--- /dev/null
+++ b/pkgs/by-name/to/toolong/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python311Packages,
+  fetchFromGitHub,
+  testers,
+  toolong,
+}:
+
+python311Packages.buildPythonApplication rec {
+  pname = "toolong";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Textualize";
+    repo = "toolong";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Zd6j1BIrsLJqptg7BXb67qY3DaeHRHieWJoYYCDHaoc=";
+  };
+
+  build-system = [ python311Packages.poetry-core ];
+  dependencies = with python311Packages; [
+    click
+    textual
+    typing-extensions
+  ];
+
+  pythonRelaxDeps = [ "textual" ];
+
+  pythonImportsCheck = [ "toolong" ];
+  doCheck = false; # no tests
+
+  passthru.tests.version = testers.testVersion {
+    package = toolong;
+    command = "${lib.getExe toolong} --version";
+  };
+
+  meta = with lib; {
+    description = "Terminal application to view, tail, merge, and search log files (plus JSONL)";
+    license = licenses.mit;
+    homepage = "https://github.com/textualize/toolong";
+    maintainers = with maintainers; [ sigmanificient ];
+    mainProgram = "tl";
+  };
+}
