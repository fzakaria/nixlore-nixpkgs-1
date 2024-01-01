From: =?utf-8?q?Nikodem_Rabuli=C5=84ski?= <nikodem@rabulinski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqlelf: init at 0.3
Date: Mon, 01 Jan 2024 21:18:55 +0000
Message-ID: <278142.patch.b80606f754b3@nixpkgs.nixlore.dev>
In-Reply-To: <278142@nixpkgs.nixlore.dev>
References: <278142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278142/commits/b80606f754b362731358f7e9a9f3aaca12119da6
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlelf/package.nix | 62 ++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/sq/sqlelf/package.nix

diff --git a/pkgs/by-name/sq/sqlelf/package.nix b/pkgs/by-name/sq/sqlelf/package.nix
new file mode 100644
index 000000000000..88e92c0ad472
--- /dev/null
+++ b/pkgs/by-name/sq/sqlelf/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, python3Packages
+, fetchPypi
+
+# ls and cat binaries are referenced in tests
+, coreutils
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "sqlelf";
+  version = "0.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-S2D918B/zuIpoF/FBTQKMjmPLjXt11wnxXMQ5rZrp7s=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    capstone
+    lief
+    apsw
+    sh
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  # Those tests depend on ls and cat being x86_64 Linux ELF files.
+  # The x86_64 check should be relaxed once sqlelf supports other architectures.
+  disabledTestPaths = lib.optionals (!stdenv.isLinux || !stdenv.isx86_64) [
+    "tests/test_sql.py"
+  ];
+
+  pytestFlagsArray = [
+    "-m" "not\\ slow"
+  ];
+
+  preCheck = ''
+    for test in tests/*.py; do
+      substituteInPlace "$test" \
+        --replace "/bin/ls" "${lib.getExe' coreutils "ls"}" \
+        --replace "/bin/cat" "${lib.getExe' coreutils "cat"}"
+    done
+  '';
+
+  meta = with lib; {
+    mainProgram = "sqlelf";
+    changelog = "https://github.com/fzakaria/sqlelf/releases/tag/v${version}";
+    description = "Explore ELF objects through the power of SQL";
+    homepage = "https://github.com/fzakaria/sqlelf";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nrabulinski ];
+  };
+}
