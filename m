From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] textlint-plugin-latex2e: init at 1.2.1-unstable-2024-02-05
Date: Fri, 17 May 2024 16:32:23 +0000
Message-ID: <312471.patch.dc4a3ade28f0@nixpkgs.nixlore.dev>
In-Reply-To: <312471@nixpkgs.nixlore.dev>
References: <312471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312471/commits/dc4a3ade28f0260ccd8b2b0ebf8af7701d6e7145
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/textlint-plugin-latex2e/package.nix    | 37 +++++++++++++++++++
 .../te/textlint-plugin-latex2e/test.tex       |  4 ++
 pkgs/by-name/te/textlint/package.nix          |  2 +
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/te/textlint-plugin-latex2e/package.nix
 create mode 100644 pkgs/by-name/te/textlint-plugin-latex2e/test.tex

diff --git a/pkgs/by-name/te/textlint-plugin-latex2e/package.nix b/pkgs/by-name/te/textlint-plugin-latex2e/package.nix
new file mode 100644
index 000000000000..5325d880a638
--- /dev/null
+++ b/pkgs/by-name/te/textlint-plugin-latex2e/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNpmPackage,
+  textlint,
+  textlint-plugin-latex2e,
+  textlint-rule-max-comma,
+}:
+
+buildNpmPackage rec {
+  pname = "textlint-plugin-latex2e";
+  version = "1.2.1-unstable-2024-02-05";
+
+  src = fetchFromGitHub {
+    owner = "textlint";
+    repo = "textlint-plugin-latex2e";
+    rev = "d3ba1be14543aaaf8e52f87d103fafb3ebb7c4b0";
+    hash = "sha256-sCDpyhnznMAkIPWK0BawWZwuR9UO/ipIG2o5hyBkJQ0=";
+  };
+
+  npmDepsHash = "sha256-u2cMZC3s4iGCWG6iVMDYfb6XbxfjCdwpzl7opkwtrU8=";
+
+  passthru.tests = textlint.testPackages {
+    inherit (textlint-plugin-latex2e) pname;
+    rule = textlint-rule-max-comma;
+    plugin = textlint-plugin-latex2e;
+    testFile = ./test.tex;
+  };
+
+  meta = {
+    description = "Textlint Plugin LaTeX2ε";
+    homepage = "https://github.com/textlint/textlint-plugin-latex2e";
+    changelog = "https://github.com/textlint/textlint-plugin-latex2e/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/by-name/te/textlint-plugin-latex2e/test.tex b/pkgs/by-name/te/textlint-plugin-latex2e/test.tex
new file mode 100644
index 000000000000..98ec66816b6d
--- /dev/null
+++ b/pkgs/by-name/te/textlint-plugin-latex2e/test.tex
@@ -0,0 +1,4 @@
+\documentclass{article}
+\begin{document}
+Nix, is a tool, that takes a unique approach to package management and system configuration, Learn how to make reproducible, declarative, and reliable systems.
+\end{document}
diff --git a/pkgs/by-name/te/textlint/package.nix b/pkgs/by-name/te/textlint/package.nix
index 9f438a5f7e81..432dba68b7d4 100644
--- a/pkgs/by-name/te/textlint/package.nix
+++ b/pkgs/by-name/te/textlint/package.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   runCommand,
   textlint,
+  textlint-plugin-latex2e,
   textlint-rule-alex,
   textlint-rule-diacritics,
   textlint-rule-max-comma,
@@ -99,6 +100,7 @@ buildNpmPackage rec {
 
     tests = lib.mergeAttrsList (
       map (package: package.tests) [
+        textlint-plugin-latex2e
         textlint-rule-alex
         textlint-rule-diacritics
         textlint-rule-max-comma
