From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pymupdf4llm: init at 0.0.17
Date: Wed, 21 May 2025 01:08:27 +0000
Message-ID: <409244.patch.82b0ae6601ef@nixpkgs.nixlore.dev>
In-Reply-To: <409244@nixpkgs.nixlore.dev>
References: <409244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409244/commits/82b0ae6601ef1853b0ed401322d863bd2c674c8e
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymupdf4llm/default.nix    | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymupdf4llm/default.nix

diff --git a/pkgs/development/python-modules/pymupdf4llm/default.nix b/pkgs/development/python-modules/pymupdf4llm/default.nix
new file mode 100644
index 000000000000..9f3a84eafde1
--- /dev/null
+++ b/pkgs/development/python-modules/pymupdf4llm/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pymupdf,
+}:
+
+buildPythonPackage rec {
+  pname = "pymupdf4llm";
+  version = "0.0.17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pymupdf";
+    repo = "RAG";
+    tag = "v${version}";
+    hash = "sha256-+RLK+UorkU8eVQJGrc7pVNZPtIpxMgA9mBKA6GeWUa0=";
+  };
+
+  sourceRoot = "${src.name}/pymupdf4llm";
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pymupdf ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    python3 - <<'EOF'
+    import fitz
+    import pymupdf4llm
+
+    doc = fitz.open()
+    page = doc.new_page()
+    page.insert_text((72, 72), "Hello, Nix!")
+    doc.save("input.pdf")
+
+    md = pymupdf4llm.to_markdown("input.pdf")
+    assert isinstance(md, str), "Returned value is not a string"
+    assert "Hello, Nix!" in md, "Returned value does not contain the expected text"
+    EOF
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "pymupdf4llm" ];
+
+  meta = {
+    description = "PyMuPDF Utilities for LLM/RAG - converts PDF pages to Markdown format for Retrieval-Augmented Generation";
+    homepage = "https://github.com/pymupdf/RAG";
+    changelog = "https://github.com/pymupdf/RAG/blob/${src.tag}/CHANGES.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ ryota2357 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 52952d3da035..15fe17db8c1a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12870,6 +12870,8 @@ self: super: with self; {
 
   pymupdf-fonts = callPackage ../development/python-modules/pymupdf-fonts { };
 
+  pymupdf4llm = callPackage ../development/python-modules/pymupdf4llm { };
+
   pymvglive = callPackage ../development/python-modules/pymvglive { };
 
   pymysensors = callPackage ../development/python-modules/pymysensors { };
