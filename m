From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] termineter: init at 1.0.6
Date: Mon, 14 Oct 2024 15:15:49 +0000
Message-ID: <348550.patch.7c26ba2dfd4b@nixpkgs.nixlore.dev>
In-Reply-To: <348550@nixpkgs.nixlore.dev>
References: <348550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348550/commits/7c26ba2dfd4bb8fd164a65609d034d8c0a18e040
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Smart Meter Security Testing Framework

https://github.com/rsmusllp/termineter
---
 pkgs/by-name/te/termineter/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/te/termineter/package.nix

diff --git a/pkgs/by-name/te/termineter/package.nix b/pkgs/by-name/te/termineter/package.nix
new file mode 100644
index 000000000000..6de9c903cd36
--- /dev/null
+++ b/pkgs/by-name/te/termineter/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "termineter";
+  version = "1.0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rsmusllp";
+    repo = "termineter";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-sJN1FNUCpQUMJNM6F2+v0NmGqu4LVYcsffwzl3Hr1CU=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    crcelk
+    pluginbase
+    pyasn1
+    pyserial
+    smoke-zephyr
+    tabulate
+    termcolor
+  ];
+
+  pythonImportsCheck = [ "termineter" ];
+
+  meta = {
+    description = "Smart Meter Security Testing Framework";
+    homepage = "https://github.com/rsmusllp/termineter";
+    changelog = "https://github.com/rsmusllp/termineter/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "termineter";
+  };
+}
