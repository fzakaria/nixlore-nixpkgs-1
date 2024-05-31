From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pgsrip: init at 0.1.11
Date: Fri, 31 May 2024 16:39:08 +0000
Message-ID: <316209.patch.bdefb92ed932@nixpkgs.nixlore.dev>
In-Reply-To: <316209@nixpkgs.nixlore.dev>
References: <316209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316209/commits/bdefb92ed932ea123b4d58168e0fe65b8cee1428
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/pg/pgsrip/package.nix | 51 ++++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/pg/pgsrip/package.nix

diff --git a/pkgs/by-name/pg/pgsrip/package.nix b/pkgs/by-name/pg/pgsrip/package.nix
new file mode 100644
index 000000000000..6f85b5878b2d
--- /dev/null
+++ b/pkgs/by-name/pg/pgsrip/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pgsrip";
+  version = "0.1.11";
+  pyproject = true;
+
+  disabled = python3Packages.pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "ratoaq2";
+    repo = "pgsrip";
+    rev = version;
+    hash = "sha256-H9gZXge+m/bCq25Fv91oFZ8Cq2SRNrKhOaDrLZkjazg=";
+  };
+
+  build-system = [ python3Packages.poetry-core ];
+
+  dependencies = with python3Packages; [
+    babelfish
+    cleanit
+    click
+    numpy
+    opencv-python
+    pysrt
+    pytesseract
+    setuptools
+    trakit
+  ];
+
+  pythonRelaxDeps = [
+    "numpy"
+    "setuptools"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rip your PGS subtitles";
+    homepage = "https://github.com/ratoaq2/pgsrip";
+    changelog = "https://github.com/ratoaq2/pgsrip/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eljamm ];
+    mainProgram = "pgsrip";
+  };
+}
