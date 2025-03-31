From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haikuporter: init at 1.3.0
Date: Mon, 31 Mar 2025 11:03:28 +0000
Message-ID: <394872.patch.bc1534ea8aec@nixpkgs.nixlore.dev>
In-Reply-To: <394872@nixpkgs.nixlore.dev>
References: <394872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394872/commits/bc1534ea8aecaefcc826bf5d0f8684d8cb6ea307
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haikuporter/package.nix | 45 +++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ha/haikuporter/package.nix

diff --git a/pkgs/by-name/ha/haikuporter/package.nix b/pkgs/by-name/ha/haikuporter/package.nix
new file mode 100644
index 000000000000..5c3c8d996cae
--- /dev/null
+++ b/pkgs/by-name/ha/haikuporter/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "haikuporter";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "haikuports";
+    repo = "haikuporter";
+    rev = version;
+    hash = "sha256-/P5W6m76dkA4k12+8aoY3j4lu2TkFgANKKtX5QgLPaA=";
+  };
+
+  build-system = [
+    python3.pkgs.poetry-core
+  ];
+
+  dependencies = with python3.pkgs; [
+    black
+    boto3
+    isort
+    pylint
+  ];
+
+  pythonRelaxDeps = [ "black" "pylint" ];
+
+  nativeBuildInputs = [ python3.pkgs.pythonRelaxDepsHook ];
+
+  pythonImportsCheck = [
+    "HaikuPorter"
+  ];
+
+  meta = {
+    description = "The tool that builds HaikuPorts recipes";
+    homepage = "https://github.com/haikuports/haikuporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "haikuporter";
+  };
+}
