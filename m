From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] doc/languages-frameworks/elisp.section.md: init
Date: Fri, 25 Oct 2024 00:47:46 +0000
Message-ID: <351056.patch.35a78bf47961@nixpkgs.nixlore.dev>
In-Reply-To: <351056@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056/commits/35a78bf47961d738fb2d2661359a7c508a2127a4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doc/redirects.json: add emacs lisp links
---
 doc/languages-frameworks/elisp.section.md | 41 +++++++++++++++++++++++
 doc/languages-frameworks/index.md         |  1 +
 doc/redirects.json                        |  6 ++++
 3 files changed, 48 insertions(+)
 create mode 100644 doc/languages-frameworks/elisp.section.md

diff --git a/doc/languages-frameworks/elisp.section.md b/doc/languages-frameworks/elisp.section.md
new file mode 100644
index 000000000000..50129964a9e4
--- /dev/null
+++ b/doc/languages-frameworks/elisp.section.md
@@ -0,0 +1,41 @@
+# Emacs Lisp {#sec-emacs-lisp}
+
+Since at least version 24, Emacs has a native package manager, `package.el`. Since its inception, many Elisp packages were created by Emacs community at large, as well as package repositories.
+
+<!--
+TODO: add a chapter about melpaBuild and the general Elisp Nix framework
+-->
+
+## Bulk Update {#sec-emacs-lisp-packages-bulk-update}
+
+The chief Elisp package repositories are:
+
+- [GNU ELPA](https://elpa.gnu.org/),
+- [NonGNU ELPA](https://elpa.nongnu.org/), and
+- [MELPA](https://melpa.org/).
+
+Nixpkgs provides a comprehensive infrastucture that leverages the contents of these Elisp repositories as Nix packages. Here we will the bulk-updating automation tooling.
+
+Inside the `pkgs/applications/editors/emacs/elisp-packages` subdirectory we find the following scripts:
+
+- `update-package-sets`
+
+  This script updates the package sets passed to it as arguments.
+
+  It accepts multiple arguments.
+
+  The only acceptable arguments are: `elpa`, `elpa-devel`, `nongnu`, `nongnu-devel`.
+
+  When an argument is not recognized, the whole function bails out with an error message.
+
+- `update-melpa`
+
+  This script updates `recipes-archive-melpa.json`, a JSON file that describes the MELPA package set.
+
+  It ignores the arguments.
+
+- `update-from-overlay`
+
+  This script downloads all the packagesets from overlay, then tests and commits them.
+
+  It ignores the arguments.
diff --git a/doc/languages-frameworks/index.md b/doc/languages-frameworks/index.md
index 50c83ec939bc..4d71a369ab08 100644
--- a/doc/languages-frameworks/index.md
+++ b/doc/languages-frameworks/index.md
@@ -65,6 +65,7 @@ dart.section.md
 dhall.section.md
 dlang.section.md
 dotnet.section.md
+elisp.section.md
 emscripten.section.md
 gnome.section.md
 go.section.md
diff --git a/doc/redirects.json b/doc/redirects.json
index fe713d03384a..0d9e61350941 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3899,6 +3899,12 @@
   "sec-emacs-config": [
     "index.html#sec-emacs-config"
   ],
+  "sec-emacs-lisp": [
+    "index.html#sec-emacs-lisp"
+  ],
+  "sec-emacs-lisp-packages-bulk-update": [
+    "index.html#sec-emacs-lisp-packages-bulk-update"
+  ],
   "sec-firefox": [
     "index.html#sec-firefox"
   ],
