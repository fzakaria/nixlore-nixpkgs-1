From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] b2-tools: init at 4.2.0
Date: Mon, 11 Nov 2024 05:19:03 +0000
Message-ID: <355132.patch.dcb7e1b9a8cb@nixpkgs.nixlore.dev>
In-Reply-To: <355132@nixpkgs.nixlore.dev>
References: <355132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355132/commits/dcb7e1b9a8cbf1108682f546f11dc29910251565
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This depends on b2sdk upgrade from 2.5.1 to 2.6.0, so there are two commits on
a single PR.
---
 pkgs/by-name/b2/b2-tools/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/b2/b2-tools/package.nix

diff --git a/pkgs/by-name/b2/b2-tools/package.nix b/pkgs/by-name/b2/b2-tools/package.nix
new file mode 100644
index 000000000000..ded9bd774270
--- /dev/null
+++ b/pkgs/by-name/b2/b2-tools/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "b2-tools";
+  version = "4.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "b2";
+    hash = "sha256-ub4sscblLBzulIryZWGdBJusYuSXDeKaPMAb/2JclTk=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    argcomplete
+    arrow
+    b2sdk
+    docutils
+    phx-class-registry
+    platformdirs
+    rst2ansi
+    tabulate
+    tqdm
+  ];
+
+  nativeBuildInputs = with python3Packages; [
+    pdm-backend
+  ];
+
+  meta = with lib; {
+    description = "The command-line tool that gives easy access to all of the capabilities of B2 Cloud Storage.";
+    homepage = "https://github.com/Backblaze/B2_Command_Line_Tool";
+    changelog = "https://github.com/Backblaze/B2_Command_Line_Tool/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pmw ];
+  };
+
+}
