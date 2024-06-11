From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tocpdf: init at 0.3.3
Date: Tue, 11 Jun 2024 21:35:11 +0000
Message-ID: <319145.patch.4098898ff6d5@nixpkgs.nixlore.dev>
In-Reply-To: <319145@nixpkgs.nixlore.dev>
References: <319145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319145/commits/4098898ff6d545ae0827620f8e749a0bf229446c
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tocpdf/package.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/to/tocpdf/package.nix

diff --git a/pkgs/by-name/to/tocpdf/package.nix b/pkgs/by-name/to/tocpdf/package.nix
new file mode 100644
index 000000000000..ac830f7d1c9f
--- /dev/null
+++ b/pkgs/by-name/to/tocpdf/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "tocpdf";
+  version = "0.3.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "tocPDF";
+    inherit version;
+    hash = "sha256-B+UcvyjWceVErf1uDyGGTGwKBCGHmSOF19Vbk15cPp8=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    pdfplumber
+    pypdf
+    tika
+    tqdm
+  ];
+
+  # no test
+  doCheck = false;
+
+  pythonImportsCheck = [ "tocPDF" ];
+
+  meta = {
+    description = "Automatic CLI tool for generating outline of PDFs based on the table of contents";
+    homepage = "https://github.com/kszenes/tocPDF";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dansbandit ];
+    mainProgram = "tocPDF";
+  };
+}
