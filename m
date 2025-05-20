From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/32] add simple test
Date: Tue, 20 May 2025 14:25:58 +0000
Message-ID: <409083.patch.7806b43e270d@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/7806b43e270d609272d737b8d05a4b7ed1b70985
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/tests/samples/chapters/chapter1.md    |  3 +++
 .../src/tests/samples/chapters/chapter2.md    |  3 +++
 .../src/tests/samples/chapters/index.md       |  6 +++++
 .../src/tests/samples/chapters/redirects.json | 11 +++++++++
 .../src/tests/test_split_into_pages.py        | 23 +++++++++++++++++++
 5 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter1.md
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter2.md
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/index.md
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/redirects.json
 create mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_into_pages.py

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter1.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter1.md
new file mode 100644
index 000000000000..cd384ca56fd2
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter1.md
@@ -0,0 +1,3 @@
+# chapter 1 {#chapter1}
+
+chapter1
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter2.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter2.md
new file mode 100644
index 000000000000..543b31ace434
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/chapter2.md
@@ -0,0 +1,3 @@
+# chapter 2 {#chapter2}
+
+chapter2
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/index.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/index.md
new file mode 100644
index 000000000000..7dcd0149d88c
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/index.md
@@ -0,0 +1,6 @@
+# index {#index}
+## h2
+```{=include=} chapters
+chapter1.md
+chapter2.md
+```
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/redirects.json b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/redirects.json
new file mode 100644
index 000000000000..c52e6b370843
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/chapters/redirects.json
@@ -0,0 +1,11 @@
+{
+  "index": [
+    "index.html#index"
+  ],
+  "chapter1": [
+    "index.html#chapter1"
+  ],
+  "chapter2": [
+    "index.html#chapter2"
+  ]
+}
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_into_pages.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_into_pages.py
new file mode 100644
index 000000000000..5724194d09a7
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_into_pages.py
@@ -0,0 +1,23 @@
+import json
+import unittest
+import shutil
+from pathlib import Path
+
+from nixos_render_docs.manual import HTMLConverter, HTMLParameters
+from nixos_render_docs.redirects import Redirects, RedirectsError
+
+
+def setup_test(sample_path: Path, test_path: Path):
+    shutil.copytree(sample_path, test_path, dirs_exist_ok=True)
+    redirects = Redirects(json.loads((test_path / "redirects.json").open().read()), '')
+    return HTMLConverter("1.0.0", HTMLParameters("", [], [], 2, 2, 2, Path("")), {}, redirects)
+
+def run_test(test_path: Path, md: HTMLConverter):
+    md.convert(test_path / 'index.md', test_path / 'index.html')
+
+def test_chapters(tmp_path):
+    """Test adding a new identifier to the source."""
+
+    md = setup_test(Path(__file__).parent / "samples/chapters", tmp_path)
+    run_test(tmp_path, md)
+
