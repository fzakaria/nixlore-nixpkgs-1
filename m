From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/python: add section about replaced/stubbed/avoided packages
Date: Fri, 23 Aug 2024 13:06:42 +0000
Message-ID: <336775.patch.7af1facfb9b7@nixpkgs.nixlore.dev>
In-Reply-To: <336775@nixpkgs.nixlore.dev>
References: <336775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336775/commits/7af1facfb9b7e2cdf1cc02389df0513917de15b7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 doc/languages-frameworks/python.section.md | 13 +++++++++++++
 doc/redirects.json                         |  5 ++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index e670702e08fa..d6a2ee33dea4 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -2210,9 +2210,22 @@ The following rules are desired to be respected:
 * Non-python runtime dependencies should be added via explicit wrapping or
   patching (using e.g. `substituteInPlace`), rather than through propagation via
   `dependencies`/`propagatedBuildInputs`, to reduce clutter in `$PATH`.
+* The list of [dependencies to avoid or replace](#python-dependencies-avoid-replace) is respected.
 
 This list is useful for reviewers as well as for self-checking when submitting packages.
 
+### Dependencies to avoid or replace {#python-dependencies-avoid-replace}
+
+Some dependencies do not make sense inside a nix build and should be completely avoided or replaced by a stub.
+Below you find a listing of the most common ones.
+
+| Package | Replacement | Reason |
+|---------|-------------|--------|
+| cmake | `python3Packages.cmake` (stub) | The package normally downloads cmake from the internet. The stub provides our cmake with the usual setup hook. |
+| ninja | `python3Packages.ninja` (stub) | The package normally downloads ninja from the internet. The stub provides our ninja with the usual setup hook. |
+| pytest-cov | `python3Packages.pytest-cov-stub` | coverage is mainly useful for development not distribution. |
+| pytest-runner | - | Dependencies cannot be downloaded and should be provided through nativeCheckInputs. |
+
 ## Package set maintenance {#python-package-set-maintenance}
 
 The whole Python package set has a lot of packages that do not see regular
diff --git a/doc/redirects.json b/doc/redirects.json
index 36f5359d4c07..4270f389f6e6 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -105,6 +105,9 @@
   "chap-packageconfig": [
     "index.html#chap-packageconfig"
   ],
+  "python-dependencies-avoid-replace": [
+    "index.html#python-dependencies-avoid-replace"
+  ],
   "python-tree-sitter": [
     "index.html#python-tree-sitter"
   ],
@@ -3021,7 +3024,7 @@
   "ex-buildGoModule": [
     "index.html#ex-buildGoModule"
   ],
-  "ssec-go-toolchain-versions" : [
+  "ssec-go-toolchain-versions": [
     "index.html#ssec-go-toolchain-versions"
   ],
   "buildGoModule-goModules-override": [
