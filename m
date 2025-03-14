From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] emacs: remove old version patches
Date: Fri, 14 Mar 2025 00:20:02 +0000
Message-ID: <389689.patch.fea691eb5cbe@nixpkgs.nixlore.dev>
In-Reply-To: <389689@nixpkgs.nixlore.dev>
References: <389689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389689/commits/fea691eb5cbe34fd452dcfffd66cc095bcba8fe2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/native-comp-driver-options-28.patch | 16 ----------------
 .../emacs/native-comp-driver-options.patch    | 19 -------------------
 2 files changed, 35 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/native-comp-driver-options-28.patch
 delete mode 100644 pkgs/applications/editors/emacs/native-comp-driver-options.patch

diff --git a/pkgs/applications/editors/emacs/native-comp-driver-options-28.patch b/pkgs/applications/editors/emacs/native-comp-driver-options-28.patch
deleted file mode 100644
index 98c6da305145..000000000000
--- a/pkgs/applications/editors/emacs/native-comp-driver-options-28.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/lisp/emacs-lisp/comp.el b/lisp/emacs-lisp/comp.el
-index a5ab12ae38..e33e71cb55 100644
---- a/lisp/emacs-lisp/comp.el
-+++ b/lisp/emacs-lisp/comp.el
-@@ -178,7 +178,7 @@ native-comp-compiler-options
-   :type '(repeat string)
-   :version "28.1")
- 
--(defcustom native-comp-driver-options nil
-+(defcustom native-comp-driver-options '(@backendPath@)
-   "Options passed verbatim to the native compiler's back-end driver.
- Note that not all options are meaningful; typically only the options
- affecting the assembler and linker are likely to be useful.
--- 
-2.37.3
-
diff --git a/pkgs/applications/editors/emacs/native-comp-driver-options.patch b/pkgs/applications/editors/emacs/native-comp-driver-options.patch
deleted file mode 100644
index 58eee35aed0a..000000000000
--- a/pkgs/applications/editors/emacs/native-comp-driver-options.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/lisp/emacs-lisp/comp.el b/lisp/emacs-lisp/comp.el
-index 2c9b79334b..50c6b5ac85 100644
---- a/lisp/emacs-lisp/comp.el
-+++ b/lisp/emacs-lisp/comp.el
-@@ -178,8 +178,9 @@ native-comp-compiler-options
-   :type '(repeat string)
-   :version "28.1")
- 
--(defcustom native-comp-driver-options (when (eq system-type 'darwin)
--                                        '("-Wl,-w"))
-+(defcustom native-comp-driver-options (append (when (eq system-type 'darwin)
-+                                                '("-Wl,-w"))
-+                                              '(@backendPath@))
-   "Options passed verbatim to the native compiler's back-end driver.
- Note that not all options are meaningful; typically only the options
- affecting the assembler and linker are likely to be useful.
--- 
-2.37.3
-
