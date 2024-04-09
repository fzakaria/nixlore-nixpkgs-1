From: "Evan Richter" <evanjrichter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghidriff: init at 0.6.2
Date: Tue, 09 Apr 2024 23:15:49 +0000
Message-ID: <302963.patch.320d9021ef35@nixpkgs.nixlore.dev>
In-Reply-To: <302963@nixpkgs.nixlore.dev>
References: <302963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302963/commits/320d9021ef35ee3992313ea4dbe0d9c1b0682cef
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghidriff/package.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/gh/ghidriff/package.nix

diff --git a/pkgs/by-name/gh/ghidriff/package.nix b/pkgs/by-name/gh/ghidriff/package.nix
new file mode 100644
index 000000000000..9a17cd9030f1
--- /dev/null
+++ b/pkgs/by-name/gh/ghidriff/package.nix
@@ -0,0 +1,42 @@
+{ lib
+, python3
+, fetchFromGitHub
+, ghidra
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "ghidriff";
+  version = "0.6.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "clearbluejar";
+    repo = "ghidriff";
+    rev = "v${version}";
+    hash = "sha256-6VcaJGycqSb6HwIBY+7Ki1Us9SBuVgyMJ6EsMwb+5ok=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  propagatedBuildInputs = [
+    python3.pkgs.mdutils
+    python3.pkgs.pyhidra
+  ];
+
+  makeWrapperArgs = [
+    "--set GHIDRA_INSTALL_DIR ${ghidra}/lib/ghidra"
+  ];
+
+  pythonImportsCheck = [ "ghidriff" ];
+
+  meta = with lib; {
+    description = "Commandline binary diffing engine using Ghidra";
+    homepage = "https://clearbluejar.github.io/ghidriff/";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ evanrichter ];
+    mainProgram = "ghidriff";
+  };
+}
