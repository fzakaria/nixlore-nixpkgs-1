From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/packages/lhapdf: add documentation
Date: Sat, 14 Sep 2024 06:22:36 +0000
Message-ID: <341754.patch.1e71925b95df@nixpkgs.nixlore.dev>
In-Reply-To: <341754@nixpkgs.nixlore.dev>
References: <341754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341754/commits/1e71925b95df3240216753c6aec6efa4316343f5
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This documents:
* The existence of the `lhapdf` package (not particularly important)
* The existence of the `lhapdf.pdf_sets` attrset (important)
* The setup hook used in all of the entries in `lhapdf.pdf_sets`
  (slightly important)

Part of #341479.
---
 doc/packages/index.md          |  1 +
 doc/packages/lhapdf.section.md | 11 +++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 doc/packages/lhapdf.section.md

diff --git a/doc/packages/index.md b/doc/packages/index.md
index d6c62770b381..89d7e477e76f 100644
--- a/doc/packages/index.md
+++ b/doc/packages/index.md
@@ -17,6 +17,7 @@ ibus.section.md
 kakoune.section.md
 krita.section.md
 linux.section.md
+lhapdf.section.md
 locales.section.md
 etc-files.section.md
 nginx.section.md
diff --git a/doc/packages/lhapdf.section.md b/doc/packages/lhapdf.section.md
new file mode 100644
index 000000000000..af07d4edd42a
--- /dev/null
+++ b/doc/packages/lhapdf.section.md
@@ -0,0 +1,11 @@
+# LHAPDF {#lhapdf}
+
+[LHAPDF](https://lhapdf.hepforge.org/) is a tool for evaluating parton distribution functions (PDFs) in high-energy physics. LHAPDF is available in the `lhapdf` package.
+
+## PDF sets {#lhapdf-sets}
+
+All of [the PDF sets made available by the LHAPDF project](https://lhapdf.hepforge.org/pdfsets.html) are available through the `lhapdf.pdf_sets` attrset.
+
+### Setup hook {#lhapdf-sets-hook}
+
+Each package provided in the `lhapdf.pdf_sets` attrset contains a setup hook which adds itself to [the `LHAPDF_DATA_PATH` environment variable](https://lhapdf.hepforge.org/#sets).
