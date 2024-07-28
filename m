From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: simplify manualPackages with packagesFromDirectoryRecursive
Date: Sun, 28 Jul 2024 12:38:50 +0000
Message-ID: <330632.patch.429bbdb5ace7@nixpkgs.nixlore.dev>
In-Reply-To: <330632@nixpkgs.nixlore.dev>
References: <330632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330632/commits/429bbdb5ace7d1c68a851ab6fb132554aea46a95
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages.nix  | 88 +-----------------
 .../manual-packages/acm-terminal/default.nix  | 34 -------
 .../manual-packages/acm-terminal/package.nix  | 34 +++++++
 .../manual-packages/acm/default.nix           | 27 ------
 .../manual-packages/acm/package.nix           | 27 ++++++
 .../manual-packages/agda2-mode/default.nix    | 15 ---
 .../manual-packages/agda2-mode/package.nix    | 15 +++
 .../manual-packages/cask/default.nix          | 77 ----------------
 .../manual-packages/cask/package.nix          | 77 ++++++++++++++++
 .../color-theme-solarized/default.nix         | 27 ------
 .../color-theme-solarized/package.nix         | 27 ++++++
 .../manual-packages/consult-gh/default.nix    | 41 ---------
 .../manual-packages/consult-gh/package.nix    | 41 +++++++++
 .../manual-packages/control-lock/default.nix  | 22 -----
 .../manual-packages/control-lock/package.nix  | 22 +++++
 .../manual-packages/copilot/default.nix       | 44 ---------
 .../manual-packages/copilot/package.nix       | 44 +++++++++
 .../manual-packages/ebuild-mode/default.nix   | 22 -----
 .../manual-packages/ebuild-mode/package.nix   | 22 +++++
 .../manual-packages/el-easydraw/default.nix   | 32 -------
 .../manual-packages/el-easydraw/package.nix   | 32 +++++++
 .../manual-packages/elisp-ffi/default.nix     | 44 ---------
 .../manual-packages/elisp-ffi/package.nix     | 44 +++++++++
 .../emacs-conflict/default.nix                | 27 ------
 .../emacs-conflict/package.nix                | 27 ++++++
 .../manual-packages/evil-markdown/default.nix | 34 -------
 .../manual-packages/evil-markdown/package.nix | 34 +++++++
 .../font-lock-plus/default.nix                | 28 ------
 .../font-lock-plus/package.nix                | 28 ++++++
 .../manual-packages/git-undo/default.nix      | 27 ------
 .../manual-packages/git-undo/package.nix      | 27 ++++++
 .../manual-packages/grid/default.nix          | 27 ------
 .../manual-packages/grid/package.nix          | 27 ++++++
 .../manual-packages/helm-words/default.nix    | 30 ------
 .../manual-packages/helm-words/package.nix    | 30 ++++++
 .../manual-packages/hsc3-mode/package.nix     | 23 +++++
 .../manual-packages/hsc3/default.nix          | 23 -----
 .../manual-packages/icicles/default.nix       | 27 ------
 .../manual-packages/icicles/package.nix       | 27 ++++++
 .../manual-packages/idris2-mode/default.nix   | 29 ------
 .../manual-packages/idris2-mode/package.nix   | 29 ++++++
 .../manual-packages/isearch-plus/default.nix  | 31 -------
 .../manual-packages/isearch-plus/package.nix  | 31 +++++++
 .../manual-packages/isearch-prop/default.nix  | 27 ------
 .../manual-packages/isearch-prop/package.nix  | 27 ++++++
 .../manual-packages/jam-mode/default.nix      | 35 -------
 .../manual-packages/jam-mode/package.nix      | 35 +++++++
 .../manual-packages/ligo-mode/default.nix     | 29 ------
 .../manual-packages/ligo-mode/package.nix     | 29 ++++++
 .../manual-packages/llvm-mode/default.nix     | 16 ----
 .../manual-packages/llvm-mode/package.nix     | 16 ++++
 .../manual-packages/lspce/default.nix         | 34 -------
 .../manual-packages/lspce/package.nix         | 34 +++++++
 .../manual-packages/mu4e/default.nix          | 33 -------
 .../manual-packages/mu4e/package.nix          | 33 +++++++
 .../manual-packages/notdeft/default.nix       | 92 -------------------
 .../manual-packages/notdeft/package.nix       | 92 +++++++++++++++++++
 .../manual-packages/ott-mode/default.nix      | 22 -----
 .../manual-packages/ott-mode/package.nix      | 22 +++++
 .../manual-packages/pod-mode/default.nix      | 35 -------
 .../manual-packages/pod-mode/package.nix      | 35 +++++++
 .../manual-packages/prisma-mode/default.nix   | 25 -----
 .../manual-packages/prisma-mode/package.nix   | 25 +++++
 .../manual-packages/prolog-mode/package.nix   | 27 ++++++
 .../manual-packages/prolog/default.nix        | 27 ------
 .../manual-packages/rect-mark/default.nix     | 30 ------
 .../manual-packages/rect-mark/package.nix     | 30 ++++++
 .../session-management-for-emacs/default.nix  | 29 ------
 .../session-management-for-emacs/package.nix  | 29 ++++++
 .../sunrise-commander/default.nix             | 29 ------
 .../sunrise-commander/package.nix             | 29 ++++++
 .../manual-packages/sv-kalender/default.nix   | 22 -----
 .../manual-packages/sv-kalender/package.nix   | 22 +++++
 .../treesit-grammars/default.nix              | 20 ----
 .../treesit-grammars/package.nix              | 20 ++++
 .../manual-packages/tsc/default.nix           | 75 ---------------
 .../manual-packages/tsc/package.nix           | 75 +++++++++++++++
 .../manual-packages/urweb-mode/default.nix    | 28 ------
 .../manual-packages/urweb-mode/package.nix    | 28 ++++++
 .../manual-packages/voicemacs/default.nix     | 58 ------------
 .../manual-packages/voicemacs/package.nix     | 58 ++++++++++++
 .../manual-packages/wat-mode/default.nix      | 27 ------
 .../manual-packages/wat-mode/package.nix      | 27 ++++++
 .../manual-packages/xapian-lite/default.nix   | 36 --------
 .../manual-packages/xapian-lite/package.nix   | 36 ++++++++
 .../manual-packages/yes-no/default.nix        | 22 -----
 .../manual-packages/yes-no/package.nix        | 22 +++++
 .../manual-packages/youtube-dl/default.nix    | 27 ------
 .../manual-packages/youtube-dl/package.nix    | 27 ++++++
 89 files changed, 1451 insertions(+), 1529 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/agda2-mode/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/agda2-mode/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/control-lock/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/control-lock/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-conflict/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-conflict/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/font-lock-plus/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/font-lock-plus/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/grid/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/grid/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/helm-words/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/helm-words/package.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3-mode/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3/default.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/icicles/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/icicles/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-plus/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-plus/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-prop/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-prop/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/jam-mode/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/jam-mode/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/ott-mode/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/ott-mode/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/package.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog-mode/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog/default.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/sv-kalender/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/sv-kalender/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/urweb-mode/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/urweb-mode/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/xapian-lite/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/xapian-lite/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/youtube-dl/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/youtube-dl/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 7880d7f7a117..34469eb19628 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -4,111 +4,33 @@ self:
 let
   inherit (self) callPackage;
 in
-{
+lib.packagesFromDirectoryRecursive {
+  inherit callPackage;
+  directory = ./manual-packages;
+}
+// {
   inherit (pkgs) emacspeak;
 
-  acm = callPackage ./manual-packages/acm { };
-
-  acm-terminal = callPackage ./manual-packages/acm-terminal { };
-
-  agda2-mode = callPackage ./manual-packages/agda2-mode { };
-
-  cask = callPackage ./manual-packages/cask { };
-
   codeium = callPackage ./manual-packages/codeium {
     inherit (pkgs) codeium;
   };
 
-  consult-gh = callPackage ./manual-packages/consult-gh { };
-
-  control-lock = callPackage ./manual-packages/control-lock { };
-
-  copilot = callPackage ./manual-packages/copilot { };
-
-  ebuild-mode = callPackage ./manual-packages/ebuild-mode { };
-
-  el-easydraw = callPackage ./manual-packages/el-easydraw { };
-
-  elisp-ffi = callPackage ./manual-packages/elisp-ffi { };
-
-  emacs-conflict = callPackage ./manual-packages/emacs-conflict { };
-
-  evil-markdown = callPackage ./manual-packages/evil-markdown { };
-
-  font-lock-plus = callPackage ./manual-packages/font-lock-plus { };
-
-  git-undo = callPackage ./manual-packages/git-undo { };
-
-  grid = callPackage ./manual-packages/grid { };
-
-  helm-words = callPackage ./manual-packages/helm-words { };
-
-  icicles = callPackage ./manual-packages/icicles { };
-
-  idris2-mode = callPackage ./manual-packages/idris2-mode { };
-
-  isearch-plus = callPackage ./manual-packages/isearch-plus { };
-
-  isearch-prop = callPackage ./manual-packages/isearch-prop { };
-
-  jam-mode = callPackage ./manual-packages/jam-mode { };
-
-  ligo-mode = callPackage ./manual-packages/ligo-mode { };
-
-  llvm-mode = callPackage ./manual-packages/llvm-mode { };
-
   lsp-bridge = callPackage ./manual-packages/lsp-bridge {
     inherit (pkgs) basedpyright git go gopls python3;
   };
 
-  lspce = callPackage ./manual-packages/lspce { };
-
   matrix-client = callPackage ./manual-packages/matrix-client {
     _map = self.map;
   };
 
-  mu4e = callPackage ./manual-packages/mu4e { };
-
-  notdeft = callPackage ./manual-packages/notdeft { };
-
-  ott-mode = callPackage ./manual-packages/ott-mode { };
-
-  pod-mode = callPackage ./manual-packages/pod-mode { };
-
-  prisma-mode = callPackage ./manual-packages/prisma-mode { };
-
   structured-haskell-mode = self.shm;
 
-  sv-kalender = callPackage ./manual-packages/sv-kalender { };
-
   texpresso = callPackage ./manual-packages/texpresso { inherit (pkgs) texpresso; };
 
   tree-sitter-langs = callPackage ./manual-packages/tree-sitter-langs { final = self; };
 
-  treesit-grammars = callPackage ./manual-packages/treesit-grammars { };
-
-  tsc = callPackage ./manual-packages/tsc { };
-
-  urweb-mode = callPackage ./manual-packages/urweb-mode { };
-
-  voicemacs = callPackage ./manual-packages/voicemacs { };
-
-  wat-mode = callPackage ./manual-packages/wat-mode { };
-
-  xapian-lite = callPackage ./manual-packages/xapian-lite { };
-
-  yes-no = callPackage ./manual-packages/yes-no { };
-
-  youtube-dl = callPackage ./manual-packages/youtube-dl { };
-
   # From old emacsPackages (pre emacsPackagesNg)
   cedille = callPackage ./manual-packages/cedille { inherit (pkgs) cedille; };
-  color-theme-solarized = callPackage ./manual-packages/color-theme-solarized { };
-  hsc3-mode = callPackage ./manual-packages/hsc3 { };
-  prolog-mode = callPackage ./manual-packages/prolog { };
-  rect-mark = callPackage ./manual-packages/rect-mark { };
-  session-management-for-emacs = callPackage ./manual-packages/session-management-for-emacs { };
-  sunrise-commander = callPackage ./manual-packages/sunrise-commander { };
 
   # camelCase aliases for some of the kebab-case expressions above
   colorThemeSolarized = self.color-theme-solarized;
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix
deleted file mode 100644
index 07e909b34a68..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  fetchFromGitHub,
-  acm,
-  popon,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "acm-terminal";
-  version = "0-unstable-2023-12-06";
-
-  src = fetchFromGitHub {
-    owner = "twlz0ne";
-    repo = "acm-terminal";
-    rev = "1851d8fa2a27d3fd8deeeb29cd21c3002b8351ba";
-    hash = "sha256-EYhFrOo0j0JSNTdcZCbyM0iLxaymUXi1u6jZy8lTOaY=";
-  };
-
-  packageRequires = [
-    acm
-    popon
-  ];
-
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-
-  meta = {
-    homepage = "https://github.com/twlz0ne/acm-terminal";
-    description = "Patch for LSP bridge acm on Terminal";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ kira-bruneau ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/package.nix
new file mode 100644
index 000000000000..07e909b34a68
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm-terminal/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  acm,
+  popon,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "acm-terminal";
+  version = "0-unstable-2023-12-06";
+
+  src = fetchFromGitHub {
+    owner = "twlz0ne";
+    repo = "acm-terminal";
+    rev = "1851d8fa2a27d3fd8deeeb29cd21c3002b8351ba";
+    hash = "sha256-EYhFrOo0j0JSNTdcZCbyM0iLxaymUXi1u6jZy8lTOaY=";
+  };
+
+  packageRequires = [
+    acm
+    popon
+  ];
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    homepage = "https://github.com/twlz0ne/acm-terminal";
+    description = "Patch for LSP bridge acm on Terminal";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kira-bruneau ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm/default.nix
deleted file mode 100644
index 1e411af1a871..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  lsp-bridge,
-  yasnippet,
-}:
-
-melpaBuild {
-  pname = "acm";
-  version = lsp-bridge.version;
-
-  src = lsp-bridge.src;
-
-  packageRequires = [ yasnippet ];
-
-  files = ''("acm/*.el" "acm/icons")'';
-
-  meta = {
-    description = "Asynchronous Completion Menu";
-    homepage = "https://github.com/manateelazycat/lsp-bridge";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      fxttr
-      kira-bruneau
-    ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm/package.nix
new file mode 100644
index 000000000000..1e411af1a871
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/acm/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  melpaBuild,
+  lsp-bridge,
+  yasnippet,
+}:
+
+melpaBuild {
+  pname = "acm";
+  version = lsp-bridge.version;
+
+  src = lsp-bridge.src;
+
+  packageRequires = [ yasnippet ];
+
+  files = ''("acm/*.el" "acm/icons")'';
+
+  meta = {
+    description = "Asynchronous Completion Menu";
+    homepage = "https://github.com/manateelazycat/lsp-bridge";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      fxttr
+      kira-bruneau
+    ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/agda2-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/agda2-mode/default.nix
deleted file mode 100644
index 5eec518036ea..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/agda2-mode/default.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ melpaBuild, haskellPackages }:
-let
-  Agda = haskellPackages.Agda;
-in
-melpaBuild {
-  pname = "agda2-mode";
-  inherit (Agda) src version;
-
-  files = ''("src/data/emacs-mode/*.el")'';
-
-  meta = {
-    inherit (Agda.meta) homepage license;
-    description = "Agda2-mode for Emacs extracted from Agda package";
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/agda2-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/agda2-mode/package.nix
new file mode 100644
index 000000000000..5eec518036ea
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/agda2-mode/package.nix
@@ -0,0 +1,15 @@
+{ melpaBuild, haskellPackages }:
+let
+  Agda = haskellPackages.Agda;
+in
+melpaBuild {
+  pname = "agda2-mode";
+  inherit (Agda) src version;
+
+  files = ''("src/data/emacs-mode/*.el")'';
+
+  meta = {
+    inherit (Agda.meta) homepage license;
+    description = "Agda2-mode for Emacs extracted from Agda package";
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/default.nix
deleted file mode 100644
index 3ab796bcbd19..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, bash
-, emacs
-, python3
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cask";
-  version = "0.8.8";
-
-  src = fetchFromGitHub {
-    owner = "cask";
-    repo = "cask";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-TlReq5sLVJj+pXmJSnepKQkNEWVhnh30iq4egM1HJMU=";
-  };
-
-  doCheck = true;
-
-  nativeBuildInputs = [ emacs ];
-  buildInputs = [
-    bash
-    python3
-  ]
-  ++ (with emacs.pkgs; [
-    ansi
-    dash
-    ecukes
-    el-mock
-    ert-async
-    ert-runner
-    f
-    git
-    noflet
-    package-build
-    s
-    servant
-    shell-split-string
-  ]);
-
-  strictDeps = true;
-
-  buildPhase = ''
-    runHook preBuild
-
-    emacs --batch -L . -f batch-byte-compile cask.el cask-cli.el
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    install -Dm444 -t $out/share/emacs/site-lisp/cask *.el *.elc
-    install -Dm555 -t $out/share/emacs/site-lisp/cask/bin bin/cask
-    ln -s $out/share/emacs/site-lisp/cask/bin/cask $out/bin/cask
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Project management for Emacs";
-    mainProgram = "cask";
-    longDescription = ''
-      Cask is a project management tool for Emacs that helps automate the
-      package development cycle; development, dependencies, testing, building,
-      packaging and more.
-    '';
-    homepage = "https://cask.readthedocs.io/en/latest/index.html";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    inherit (emacs.meta) platforms;
-  };
-})
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
new file mode 100644
index 000000000000..3ab796bcbd19
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
@@ -0,0 +1,77 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, bash
+, emacs
+, python3
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cask";
+  version = "0.8.8";
+
+  src = fetchFromGitHub {
+    owner = "cask";
+    repo = "cask";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-TlReq5sLVJj+pXmJSnepKQkNEWVhnh30iq4egM1HJMU=";
+  };
+
+  doCheck = true;
+
+  nativeBuildInputs = [ emacs ];
+  buildInputs = [
+    bash
+    python3
+  ]
+  ++ (with emacs.pkgs; [
+    ansi
+    dash
+    ecukes
+    el-mock
+    ert-async
+    ert-runner
+    f
+    git
+    noflet
+    package-build
+    s
+    servant
+    shell-split-string
+  ]);
+
+  strictDeps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    emacs --batch -L . -f batch-byte-compile cask.el cask-cli.el
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -Dm444 -t $out/share/emacs/site-lisp/cask *.el *.elc
+    install -Dm555 -t $out/share/emacs/site-lisp/cask/bin bin/cask
+    ln -s $out/share/emacs/site-lisp/cask/bin/cask $out/bin/cask
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Project management for Emacs";
+    mainProgram = "cask";
+    longDescription = ''
+      Cask is a project management tool for Emacs that helps automate the
+      package development cycle; development, dependencies, testing, building,
+      packaging and more.
+    '';
+    homepage = "https://cask.readthedocs.io/en/latest/index.html";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ AndersonTorres ];
+    inherit (emacs.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
deleted file mode 100644
index 7c047fe32f4e..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  melpaBuild,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "color-theme-solarized";
-  version = "0-unstable-2023-02-09";
-
-  src = fetchFromGitHub {
-    owner = "sellout";
-    repo = "emacs-color-theme-solarized";
-    rev = "b186e5d62d0b83cbf5cf38f7eb7a199dea9a3ee3";
-    hash = "sha256-7E8r56dzfD06tsQEnqU5mWSbwz9x9QPbzken2J/fhlg=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-
-  meta = {
-    homepage = "http://ethanschoonover.com/solarized";
-    description = "Precision colors for machines and people; Emacs implementation";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/package.nix
new file mode 100644
index 000000000000..7c047fe32f4e
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  melpaBuild,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "color-theme-solarized";
+  version = "0-unstable-2023-02-09";
+
+  src = fetchFromGitHub {
+    owner = "sellout";
+    repo = "emacs-color-theme-solarized";
+    rev = "b186e5d62d0b83cbf5cf38f7eb7a199dea9a3ee3";
+    hash = "sha256-7E8r56dzfD06tsQEnqU5mWSbwz9x9QPbzken2J/fhlg=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    homepage = "http://ethanschoonover.com/solarized";
+    description = "Precision colors for machines and people; Emacs implementation";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
deleted file mode 100644
index 52dfd2ea095c..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  consult,
-  embark,
-  fetchFromGitHub,
-  forge,
-  gh,
-  markdown-mode,
-  melpaBuild,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "consult-gh";
-  version = "0.12-unstable-2024-04-23";
-
-  src = fetchFromGitHub {
-    owner = "armindarvish";
-    repo = "consult-gh";
-    rev = "3a07139a1f7e38b959ce177a122c8f47c401d7fa";
-    hash = "sha256-BZloG5RuQzC2RwCfvqPPhGcbsCabQWBnRHdU62rwNdo=";
-  };
-
-  packageRequires = [
-    consult
-    embark
-    forge
-    markdown-mode
-  ];
-
-  propagatedUserEnvPkgs = [ gh ];
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    homepage = "https://github.com/armindarvish/consult-gh";
-    description = "GitHub CLI client inside GNU Emacs using Consult";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/package.nix
new file mode 100644
index 000000000000..52dfd2ea095c
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  consult,
+  embark,
+  fetchFromGitHub,
+  forge,
+  gh,
+  markdown-mode,
+  melpaBuild,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "consult-gh";
+  version = "0.12-unstable-2024-04-23";
+
+  src = fetchFromGitHub {
+    owner = "armindarvish";
+    repo = "consult-gh";
+    rev = "3a07139a1f7e38b959ce177a122c8f47c401d7fa";
+    hash = "sha256-BZloG5RuQzC2RwCfvqPPhGcbsCabQWBnRHdU62rwNdo=";
+  };
+
+  packageRequires = [
+    consult
+    embark
+    forge
+    markdown-mode
+  ];
+
+  propagatedUserEnvPkgs = [ gh ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/armindarvish/consult-gh";
+    description = "GitHub CLI client inside GNU Emacs using Consult";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/control-lock/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/control-lock/default.nix
deleted file mode 100644
index 5a352c5c3bc4..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/control-lock/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  lib,
-  fetchurl,
-  melpaBuild,
-}:
-
-melpaBuild {
-  pname = "control-lock";
-  version = "1.1.2";
-
-  src = fetchurl {
-    url = "https://raw.githubusercontent.com/emacsmirror/emacswiki.org/185fdc34fb1e02b43759ad933d3ee5646b0e78f8/control-lock.el";
-    hash = "sha256-JCrmS3FSGDHSR+eAR0X/uO0nAgd3TUmFxwEVH5+KV+4=";
-  };
-
-  meta = {
-    homepage = "https://www.emacswiki.org/emacs/control-lock.el";
-    description = "Like caps-lock, but for your control key";
-    license = lib.licenses.free;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/control-lock/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/control-lock/package.nix
new file mode 100644
index 000000000000..5a352c5c3bc4
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/control-lock/package.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchurl,
+  melpaBuild,
+}:
+
+melpaBuild {
+  pname = "control-lock";
+  version = "1.1.2";
+
+  src = fetchurl {
+    url = "https://raw.githubusercontent.com/emacsmirror/emacswiki.org/185fdc34fb1e02b43759ad933d3ee5646b0e78f8/control-lock.el";
+    hash = "sha256-JCrmS3FSGDHSR+eAR0X/uO0nAgd3TUmFxwEVH5+KV+4=";
+  };
+
+  meta = {
+    homepage = "https://www.emacswiki.org/emacs/control-lock.el";
+    description = "Like caps-lock, but for your control key";
+    license = lib.licenses.free;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
deleted file mode 100644
index 406bd0c71100..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  dash,
-  editorconfig,
-  f,
-  fetchFromGitHub,
-  nodejs,
-  s,
-  melpaBuild,
-}:
-melpaBuild {
-  pname = "copilot";
-  version = "0-unstable-2024-05-01";
-
-  src = fetchFromGitHub {
-    owner = "copilot-emacs";
-    repo = "copilot.el";
-    rev = "733bff26450255e092c10873580e9abfed8a81b8";
-    sha256 = "sha256-Knp36PtgA73gtYO+W1clQfr570bKCxTFsGW3/iH86A0=";
-  };
-
-  files = ''(:defaults "dist")'';
-
-  packageRequires = [
-    dash
-    editorconfig
-    f
-    s
-  ];
-
-  propagatedUserEnvPkgs = [ nodejs ];
-
-  meta = {
-    description = "Unofficial copilot plugin for Emacs";
-    homepage = "https://github.com/copilot-emacs/copilot.el";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bbigras ];
-    platforms = [
-      "x86_64-darwin"
-      "x86_64-linux"
-      "x86_64-windows"
-    ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
new file mode 100644
index 000000000000..406bd0c71100
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  dash,
+  editorconfig,
+  f,
+  fetchFromGitHub,
+  nodejs,
+  s,
+  melpaBuild,
+}:
+melpaBuild {
+  pname = "copilot";
+  version = "0-unstable-2024-05-01";
+
+  src = fetchFromGitHub {
+    owner = "copilot-emacs";
+    repo = "copilot.el";
+    rev = "733bff26450255e092c10873580e9abfed8a81b8";
+    sha256 = "sha256-Knp36PtgA73gtYO+W1clQfr570bKCxTFsGW3/iH86A0=";
+  };
+
+  files = ''(:defaults "dist")'';
+
+  packageRequires = [
+    dash
+    editorconfig
+    f
+    s
+  ];
+
+  propagatedUserEnvPkgs = [ nodejs ];
+
+  meta = {
+    description = "Unofficial copilot plugin for Emacs";
+    homepage = "https://github.com/copilot-emacs/copilot.el";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bbigras ];
+    platforms = [
+      "x86_64-darwin"
+      "x86_64-linux"
+      "x86_64-windows"
+    ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix
deleted file mode 100644
index b6c53e26c5ed..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  fetchzip,
-}:
-
-melpaBuild rec {
-  pname = "ebuild-mode";
-  version = "1.72";
-
-  src = fetchzip {
-    url = "https://gitweb.gentoo.org/proj/ebuild-mode.git/snapshot/ebuild-mode-${version}.tar.bz2";
-    hash = "sha256-GFEDWT88Boz/DxEcmFgf7u2NOoMjAN05yRiYwoYtvXc=";
-  };
-
-  meta = {
-    homepage = "https://gitweb.gentoo.org/proj/ebuild-mode.git/";
-    description = "Major modes for Gentoo package files";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ qyliss ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/package.nix
new file mode 100644
index 000000000000..b6c53e26c5ed
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ebuild-mode/package.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  melpaBuild,
+  fetchzip,
+}:
+
+melpaBuild rec {
+  pname = "ebuild-mode";
+  version = "1.72";
+
+  src = fetchzip {
+    url = "https://gitweb.gentoo.org/proj/ebuild-mode.git/snapshot/ebuild-mode-${version}.tar.bz2";
+    hash = "sha256-GFEDWT88Boz/DxEcmFgf7u2NOoMjAN05yRiYwoYtvXc=";
+  };
+
+  meta = {
+    homepage = "https://gitweb.gentoo.org/proj/ebuild-mode.git/";
+    description = "Major modes for Gentoo package files";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ qyliss ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/default.nix
deleted file mode 100644
index b69423e58331..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  fetchFromGitHub,
-  gzip,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "edraw";
-  version = "1.2.0-unstable-2024-07-24";
-
-  src = fetchFromGitHub {
-    owner = "misohena";
-    repo = "el-easydraw";
-    rev = "6f93e744d5f62de2176d3d0f0aa1f9e8d84ccefd";
-    hash = "sha256-dXu4hDC4qE7W+KkWb9HIqYwesOKisMiZSTAulDpjyfA=";
-  };
-
-  propagatedUserEnvPkgs = [ gzip ];
-
-  files = ''(:defaults "msg")'';
-
-  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
-
-  meta = {
-    homepage = "https://github.com/misohena/el-easydraw";
-    description = "Embedded drawing tool for Emacs";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ brahyerr ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
new file mode 100644
index 000000000000..b69423e58331
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/el-easydraw/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  gzip,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "edraw";
+  version = "1.2.0-unstable-2024-07-24";
+
+  src = fetchFromGitHub {
+    owner = "misohena";
+    repo = "el-easydraw";
+    rev = "6f93e744d5f62de2176d3d0f0aa1f9e8d84ccefd";
+    hash = "sha256-dXu4hDC4qE7W+KkWb9HIqYwesOKisMiZSTAulDpjyfA=";
+  };
+
+  propagatedUserEnvPkgs = [ gzip ];
+
+  files = ''(:defaults "msg")'';
+
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+
+  meta = {
+    homepage = "https://github.com/misohena/el-easydraw";
+    description = "Embedded drawing tool for Emacs";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ brahyerr ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix
deleted file mode 100644
index 3bc5b686e548..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  libffi,
-  melpaBuild,
-  pkg-config,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "elisp-ffi";
-  version = "1.0.0-unstable-2017-05-18";
-
-  src = fetchFromGitHub {
-    owner = "skeeto";
-    repo = "elisp-ffi";
-    rev = "da37c516a0e59bdce63fb2dc006a231dee62a1d9";
-    hash = "sha256-StOezQEnNTjRmjY02ub5FRh59aL6gWfw+qgboz0wF94=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ libffi ];
-
-  preBuild = ''
-    mv ffi.el elisp-ffi.el
-    make
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    homepage = "https://github.com/skeeto/elisp-ffi";
-    description = "Emacs Lisp Foreign Function Interface";
-    longDescription = ''
-      This library provides an FFI for Emacs Lisp so that Emacs
-      programs can invoke functions in native libraries. It works by
-      driving a subprocess to do the heavy lifting, passing result
-      values on to Emacs.
-    '';
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/package.nix
new file mode 100644
index 000000000000..3bc5b686e548
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elisp-ffi/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  libffi,
+  melpaBuild,
+  pkg-config,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "elisp-ffi";
+  version = "1.0.0-unstable-2017-05-18";
+
+  src = fetchFromGitHub {
+    owner = "skeeto";
+    repo = "elisp-ffi";
+    rev = "da37c516a0e59bdce63fb2dc006a231dee62a1d9";
+    hash = "sha256-StOezQEnNTjRmjY02ub5FRh59aL6gWfw+qgboz0wF94=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libffi ];
+
+  preBuild = ''
+    mv ffi.el elisp-ffi.el
+    make
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/skeeto/elisp-ffi";
+    description = "Emacs Lisp Foreign Function Interface";
+    longDescription = ''
+      This library provides an FFI for Emacs Lisp so that Emacs
+      programs can invoke functions in native libraries. It works by
+      driving a subprocess to do the heavy lifting, passing result
+      values on to Emacs.
+    '';
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-conflict/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-conflict/default.nix
deleted file mode 100644
index fea6905e6f31..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-conflict/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  melpaBuild,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "emacs-conflict";
-  version = "0-unstable-2022-11-21";
-
-  src = fetchFromGitHub {
-    owner = "ibizaman";
-    repo = "emacs-conflict";
-    rev = "9f236b93930f3ceb4cb0258cf935c99599191de3";
-    hash = "sha256-DIGvnotSQYIgHxGxtyCALHd8ZbrfkmdvjLXlkcqQ6v4=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-
-  meta = {
-    homepage = "https://github.com/ibizaman/emacs-conflict";
-    description = "Resolve conflicts happening when using file synchronization tools";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ibizaman ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-conflict/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-conflict/package.nix
new file mode 100644
index 000000000000..fea6905e6f31
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-conflict/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  melpaBuild,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "emacs-conflict";
+  version = "0-unstable-2022-11-21";
+
+  src = fetchFromGitHub {
+    owner = "ibizaman";
+    repo = "emacs-conflict";
+    rev = "9f236b93930f3ceb4cb0258cf935c99599191de3";
+    hash = "sha256-DIGvnotSQYIgHxGxtyCALHd8ZbrfkmdvjLXlkcqQ6v4=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    homepage = "https://github.com/ibizaman/emacs-conflict";
+    description = "Resolve conflicts happening when using file synchronization tools";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ibizaman ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
deleted file mode 100644
index 57249b72fbb8..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  evil,
-  fetchFromGitHub,
-  markdown-mode,
-  melpaBuild,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "evil-markdown";
-  version = "0-unstable-2021-07-21";
-
-  src = fetchFromGitHub {
-    owner = "Somelauw";
-    repo = "evil-markdown";
-    rev = "8e6cc68af83914b2fa9fd3a3b8472573dbcef477";
-    hash = "sha256-HBBuZ1VWIn6kwK5CtGIvHM1+9eiNiKPH0GUsyvpUVN8=";
-  };
-
-  packageRequires = [
-    evil
-    markdown-mode
-  ];
-
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-
-  meta = {
-    homepage = "https://github.com/Somelauw/evil-markdown";
-    description = "Integrates Emacs evil and markdown";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ leungbk ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/package.nix
new file mode 100644
index 000000000000..57249b72fbb8
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  evil,
+  fetchFromGitHub,
+  markdown-mode,
+  melpaBuild,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "evil-markdown";
+  version = "0-unstable-2021-07-21";
+
+  src = fetchFromGitHub {
+    owner = "Somelauw";
+    repo = "evil-markdown";
+    rev = "8e6cc68af83914b2fa9fd3a3b8472573dbcef477";
+    hash = "sha256-HBBuZ1VWIn6kwK5CtGIvHM1+9eiNiKPH0GUsyvpUVN8=";
+  };
+
+  packageRequires = [
+    evil
+    markdown-mode
+  ];
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    homepage = "https://github.com/Somelauw/evil-markdown";
+    description = "Integrates Emacs evil and markdown";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ leungbk ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/font-lock-plus/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/font-lock-plus/default.nix
deleted file mode 100644
index d7e8390b40b8..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/font-lock-plus/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  melpaBuild,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "font-lock-plus";
-  ename = "font-lock+";
-  version = "208-unstable-2018-01-01";
-
-  src = fetchFromGitHub {
-    owner = "emacsmirror";
-    repo = "font-lock-plus";
-    rev = "f2c1ddcd4c9d581bd32be88fad026b49f98b6541";
-    hash = "sha256-lFmdVMXIIXZ9ZohAJw5rhxpTv017qIyzmpuKOWDdeJ4=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    homepage = "https://github.com/emacsmirror/font-lock-plus";
-    description = "Enhancements to standard library font-lock.el";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/font-lock-plus/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/font-lock-plus/package.nix
new file mode 100644
index 000000000000..d7e8390b40b8
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/font-lock-plus/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  melpaBuild,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "font-lock-plus";
+  ename = "font-lock+";
+  version = "208-unstable-2018-01-01";
+
+  src = fetchFromGitHub {
+    owner = "emacsmirror";
+    repo = "font-lock-plus";
+    rev = "f2c1ddcd4c9d581bd32be88fad026b49f98b6541";
+    hash = "sha256-lFmdVMXIIXZ9ZohAJw5rhxpTv017qIyzmpuKOWDdeJ4=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/emacsmirror/font-lock-plus";
+    description = "Enhancements to standard library font-lock.el";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix
deleted file mode 100644
index b1a490fb2c9b..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  melpaBuild,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "git-undo";
-  version = "0-unstable-2022-08-07";
-
-  src = fetchFromGitHub {
-    owner = "jwiegley";
-    repo = "git-undo-el";
-    rev = "3d9c95fc40a362eae4b88e20ee21212d234a9ee6";
-    hash = "sha256-xwVCAdxnIRHrFNWvtlM3u6CShsUiGgl1CiBTsp2x7IM=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-
-  meta = {
-    homepage = "https://github.com/jwiegley/git-undo-el";
-    description = "Revert region to most recent Git-historical version";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ leungbk ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/package.nix
new file mode 100644
index 000000000000..b1a490fb2c9b
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  melpaBuild,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "git-undo";
+  version = "0-unstable-2022-08-07";
+
+  src = fetchFromGitHub {
+    owner = "jwiegley";
+    repo = "git-undo-el";
+    rev = "3d9c95fc40a362eae4b88e20ee21212d234a9ee6";
+    hash = "sha256-xwVCAdxnIRHrFNWvtlM3u6CShsUiGgl1CiBTsp2x7IM=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    homepage = "https://github.com/jwiegley/git-undo-el";
+    description = "Revert region to most recent Git-historical version";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ leungbk ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/grid/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/grid/default.nix
deleted file mode 100644
index 0b8b5108043c..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/grid/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  melpaBuild,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "grid";
-  version = "0-unstable-2024-05-26";
-
-  src = fetchFromGitHub {
-    owner = "ichernyshovvv";
-    repo = "grid.el";
-    rev = "564eccf4e009955f1a6c268382d00e157d4eb302";
-    hash = "sha256-3QDw4W3FbFvb2zpkDHAo9BJKxs3LaehyvUVJPKqS9RE=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-
-  meta = {
-    homepage = "https://github.com/ichernyshovvv/grid.el";
-    description = "Library to put text data into boxes and manipulate them";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/grid/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/grid/package.nix
new file mode 100644
index 000000000000..0b8b5108043c
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/grid/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  melpaBuild,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "grid";
+  version = "0-unstable-2024-05-26";
+
+  src = fetchFromGitHub {
+    owner = "ichernyshovvv";
+    repo = "grid.el";
+    rev = "564eccf4e009955f1a6c268382d00e157d4eb302";
+    hash = "sha256-3QDw4W3FbFvb2zpkDHAo9BJKxs3LaehyvUVJPKqS9RE=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    homepage = "https://github.com/ichernyshovvv/grid.el";
+    description = "Library to put text data into boxes and manipulate them";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/helm-words/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/helm-words/default.nix
deleted file mode 100644
index 8e99b427cb44..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/helm-words/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  dictionary,
-  fetchFromGitHub,
-  helm,
-  melpaBuild,
-}:
-
-melpaBuild {
-  pname = "helm-words";
-  version = "0-unstable-2019-03-12";
-
-  src = fetchFromGitHub {
-    owner = "emacsmirror";
-    repo = "helm-words";
-    rev = "e6387ece1940a06695b9d910de3d90252efb8d29";
-    hash = "sha256-rh8YKDLZZCUE6JnnRnFyDDyUjK+35+M2dkawR/+qwNM=";
-  };
-
-  packageRequires = [
-    dictionary
-    helm
-  ];
-
-  meta = {
-    homepage = "https://github.com/emacsmirror/helm-words";
-    description = "Helm extension for looking up words in dictionaries and thesauri";
-    license = lib.licenses.gpl3Plus;
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/helm-words/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/helm-words/package.nix
new file mode 100644
index 000000000000..8e99b427cb44
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/helm-words/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  dictionary,
+  fetchFromGitHub,
+  helm,
+  melpaBuild,
+}:
+
+melpaBuild {
+  pname = "helm-words";
+  version = "0-unstable-2019-03-12";
+
+  src = fetchFromGitHub {
+    owner = "emacsmirror";
+    repo = "helm-words";
+    rev = "e6387ece1940a06695b9d910de3d90252efb8d29";
+    hash = "sha256-rh8YKDLZZCUE6JnnRnFyDDyUjK+35+M2dkawR/+qwNM=";
+  };
+
+  packageRequires = [
+    dictionary
+    helm
+  ];
+
+  meta = {
+    homepage = "https://github.com/emacsmirror/helm-words";
+    description = "Helm extension for looking up words in dictionaries and thesauri";
+    license = lib.licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3-mode/package.nix
new file mode 100644
index 000000000000..efa79b9ebb05
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3-mode/package.nix
@@ -0,0 +1,23 @@
+{
+  melpaBuild,
+  haskell-mode,
+  haskellPackages,
+}:
+
+let
+  inherit (haskellPackages) hsc3;
+in
+melpaBuild {
+  pname = "hsc3-mode";
+  ename = "hsc3";
+  inherit (hsc3) src version;
+
+  files = ''("emacs/*.el")'';
+
+  packageRequires = [ haskell-mode ];
+
+  meta = {
+    inherit (hsc3.meta) homepage license;
+    description = "Emacs mode for hsc3";
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3/default.nix
deleted file mode 100644
index efa79b9ebb05..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/hsc3/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  melpaBuild,
-  haskell-mode,
-  haskellPackages,
-}:
-
-let
-  inherit (haskellPackages) hsc3;
-in
-melpaBuild {
-  pname = "hsc3-mode";
-  ename = "hsc3";
-  inherit (hsc3) src version;
-
-  files = ''("emacs/*.el")'';
-
-  packageRequires = [ haskell-mode ];
-
-  meta = {
-    inherit (hsc3.meta) homepage license;
-    description = "Emacs mode for hsc3";
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/icicles/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/icicles/default.nix
deleted file mode 100644
index 59b584d9f9c8..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/icicles/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  melpaBuild,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "icicles";
-  version = "0-unstable-2023-07-27";
-
-  src = fetchFromGitHub {
-    owner = "emacsmirror";
-    repo = "icicles";
-    rev = "dfc1d9caf1b5156567292c9548547a2975a841bc";
-    hash = "sha256-Xbt0D9EgmvN1hDTeLbdxq1ARHObj8M4GfH2sbFILRTI=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-
-  meta = {
-    homepage = "https://emacswiki.org/emacs/Icicles";
-    description = "Emacs library that enhances minibuffer completion";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/icicles/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/icicles/package.nix
new file mode 100644
index 000000000000..59b584d9f9c8
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/icicles/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  melpaBuild,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "icicles";
+  version = "0-unstable-2023-07-27";
+
+  src = fetchFromGitHub {
+    owner = "emacsmirror";
+    repo = "icicles";
+    rev = "dfc1d9caf1b5156567292c9548547a2975a841bc";
+    hash = "sha256-Xbt0D9EgmvN1hDTeLbdxq1ARHObj8M4GfH2sbFILRTI=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    homepage = "https://emacswiki.org/emacs/Icicles";
+    description = "Emacs library that enhances minibuffer completion";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/default.nix
deleted file mode 100644
index 5148daad1903..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  melpaBuild,
-  prop-menu,
-}:
-
-melpaBuild rec {
-  pname = "idris2-mode";
-  version = "1.1";
-
-  src = fetchFromGitHub {
-    owner = "idris-community";
-    repo = "idris2-mode";
-    rev = version;
-    hash = "sha256-rTeVjkAw44Q35vjaERs4uoZRJ6XR3FKplEUCVPHhY7Q=";
-  };
-
-  packageRequires = [
-    prop-menu
-  ];
-
-  meta = {
-    homepage = "https://github.com/idris-community/idris2-mode";
-    description = "Emacs mode for editing Idris 2 code";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ wuyoli ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/package.nix
new file mode 100644
index 000000000000..5148daad1903
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  melpaBuild,
+  prop-menu,
+}:
+
+melpaBuild rec {
+  pname = "idris2-mode";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "idris-community";
+    repo = "idris2-mode";
+    rev = version;
+    hash = "sha256-rTeVjkAw44Q35vjaERs4uoZRJ6XR3FKplEUCVPHhY7Q=";
+  };
+
+  packageRequires = [
+    prop-menu
+  ];
+
+  meta = {
+    homepage = "https://github.com/idris-community/idris2-mode";
+    description = "Emacs mode for editing Idris 2 code";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ wuyoli ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-plus/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-plus/default.nix
deleted file mode 100644
index 84dd7a194166..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-plus/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  fetchFromGitHub,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "isearch-plus";
-  ename = "isearch+";
-  version = "3434-unstable-2023-09-27";
-
-  src = fetchFromGitHub {
-    owner = "emacsmirror";
-    repo = "isearch-plus";
-    rev = "b10a36fb6bb8b45ff9d924107384e3bf0cee201d";
-    hash = "sha256-h/jkIWjkLFbtBp9F+lhA3CulYy2XaeloLmexR0CDm3E=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    homepage = "https://www.emacswiki.org/emacs/IsearchPlus";
-    description = "Extensions to isearch";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      leungbk
-      AndersonTorres
-    ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-plus/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-plus/package.nix
new file mode 100644
index 000000000000..84dd7a194166
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-plus/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "isearch-plus";
+  ename = "isearch+";
+  version = "3434-unstable-2023-09-27";
+
+  src = fetchFromGitHub {
+    owner = "emacsmirror";
+    repo = "isearch-plus";
+    rev = "b10a36fb6bb8b45ff9d924107384e3bf0cee201d";
+    hash = "sha256-h/jkIWjkLFbtBp9F+lhA3CulYy2XaeloLmexR0CDm3E=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    homepage = "https://www.emacswiki.org/emacs/IsearchPlus";
+    description = "Extensions to isearch";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      leungbk
+      AndersonTorres
+    ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-prop/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-prop/default.nix
deleted file mode 100644
index c97d3cc2d491..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-prop/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  melpaBuild,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "isearch-prop";
-  version = "0-unstable-2022-12-30";
-
-  src = fetchFromGitHub {
-    owner = "emacsmirror";
-    repo = "isearch-prop";
-    rev = "5787fd57977c0d6c416ce71471c3b9da246dfb78";
-    hash = "sha256-Xli7TxBenl5cDMJv3Qz7ZELFpvJKStMploLpf9a+uoA=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-
-  meta = {
-    homepage = "https://www.emacswiki.org/emacs/IsearchPlus";
-    description = "Search text- or overlay-property contexts";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ leungbk AndersonTorres ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-prop/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-prop/package.nix
new file mode 100644
index 000000000000..c97d3cc2d491
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/isearch-prop/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  melpaBuild,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "isearch-prop";
+  version = "0-unstable-2022-12-30";
+
+  src = fetchFromGitHub {
+    owner = "emacsmirror";
+    repo = "isearch-prop";
+    rev = "5787fd57977c0d6c416ce71471c3b9da246dfb78";
+    hash = "sha256-Xli7TxBenl5cDMJv3Qz7ZELFpvJKStMploLpf9a+uoA=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    homepage = "https://www.emacswiki.org/emacs/IsearchPlus";
+    description = "Search text- or overlay-property contexts";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ leungbk AndersonTorres ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/jam-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/jam-mode/default.nix
deleted file mode 100644
index 418f201fa933..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/jam-mode/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  fetchurl,
-}:
-
-melpaBuild rec {
-  pname = "jam-mode";
-  version = "0.3";
-
-  src = fetchurl {
-    url = "https://dev.gentoo.org/~ulm/distfiles/${pname}-${version}.el.xz";
-    hash = "sha256-0IlYqbPa4AAwOpjdd20k8hqtvDhZmcz1WHa/LHx8kMk=";
-  };
-
-  unpackPhase = ''
-    runHook preUnpack
-
-    xz -cd $src > jam-mode.el
-
-    runHook postUnpack
-  '';
-
-  postPatch = ''
-    echo ";;; jam-mode.el ---" > tmp.el
-    cat jam-mode.el >> tmp.el
-    mv tmp.el jam-mode.el
-  '';
-
-  meta = {
-    description = "Emacs major mode for editing Jam files";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ qyliss ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/jam-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/jam-mode/package.nix
new file mode 100644
index 000000000000..418f201fa933
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/jam-mode/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  melpaBuild,
+  fetchurl,
+}:
+
+melpaBuild rec {
+  pname = "jam-mode";
+  version = "0.3";
+
+  src = fetchurl {
+    url = "https://dev.gentoo.org/~ulm/distfiles/${pname}-${version}.el.xz";
+    hash = "sha256-0IlYqbPa4AAwOpjdd20k8hqtvDhZmcz1WHa/LHx8kMk=";
+  };
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    xz -cd $src > jam-mode.el
+
+    runHook postUnpack
+  '';
+
+  postPatch = ''
+    echo ";;; jam-mode.el ---" > tmp.el
+    cat jam-mode.el >> tmp.el
+    mv tmp.el jam-mode.el
+  '';
+
+  meta = {
+    description = "Emacs major mode for editing Jam files";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ qyliss ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix
deleted file mode 100644
index 7c9df31e5c28..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  fetchFromGitLab,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "ligo-mode";
-  version = "1.7.1-unstable-2024-07-17";
-
-  src = fetchFromGitLab {
-    owner = "ligolang";
-    repo = "ligo";
-    rev = "09afc3ff3dd9c88b2dfbc563278a78a099b39902";
-    hash = "sha256-AX0zZljZPrfBlpdgCNuiq0JaYpHcVBdHHZ9jM31LlQs=";
-  };
-
-  files = ''("tools/emacs/ligo-mode.el")'';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Major mode for editing LIGO source code";
-    homepage = "https://gitlab.com/ligolang/ligo";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/package.nix
new file mode 100644
index 000000000000..7c9df31e5c28
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ligo-mode/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitLab,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "ligo-mode";
+  version = "1.7.1-unstable-2024-07-17";
+
+  src = fetchFromGitLab {
+    owner = "ligolang";
+    repo = "ligo";
+    rev = "09afc3ff3dd9c88b2dfbc563278a78a099b39902";
+    hash = "sha256-AX0zZljZPrfBlpdgCNuiq0JaYpHcVBdHHZ9jM31LlQs=";
+  };
+
+  files = ''("tools/emacs/ligo-mode.el")'';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Major mode for editing LIGO source code";
+    homepage = "https://gitlab.com/ligolang/ligo";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix
deleted file mode 100644
index 9fef79b3312d..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ melpaBuild, llvmPackages }:
-
-melpaBuild {
-  pname = "llvm-mode";
-  inherit (llvmPackages.llvm) src version;
-
-  files = ''
-    ("llvm/utils/emacs/*.el"
-     "llvm/utils/emacs/README")
-  '';
-
-  meta = {
-    inherit (llvmPackages.llvm.meta) homepage license;
-    description = "Major mode for the LLVM assembler language";
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/package.nix
new file mode 100644
index 000000000000..9fef79b3312d
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/package.nix
@@ -0,0 +1,16 @@
+{ melpaBuild, llvmPackages }:
+
+melpaBuild {
+  pname = "llvm-mode";
+  inherit (llvmPackages.llvm) src version;
+
+  files = ''
+    ("llvm/utils/emacs/*.el"
+     "llvm/utils/emacs/README")
+  '';
+
+  meta = {
+    inherit (llvmPackages.llvm.meta) homepage license;
+    description = "Major mode for the LLVM assembler language";
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/default.nix
deleted file mode 100644
index 78325d90bf78..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  callPackage,
-  f,
-  markdown-mode,
-  melpaBuild,
-  nix-update-script,
-  yasnippet,
-}:
-
-let
-  lspce-module = callPackage ./module.nix { };
-in
-melpaBuild {
-  pname = "lspce";
-  inherit (lspce-module) version src meta;
-
-  packageRequires = [
-    f
-    markdown-mode
-    yasnippet
-  ];
-
-  # to compile lspce.el, it needs lspce-module.so
-  files = ''(:defaults "${lib.getLib lspce-module}/lib/lspce-module.*")'';
-
-  passthru = {
-    inherit lspce-module;
-    updateScript = nix-update-script {
-      attrPath = "emacsPackages.lspce.lspce-module";
-      extraArgs = [ "--version=branch" ];
-    };
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
new file mode 100644
index 000000000000..78325d90bf78
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  callPackage,
+  f,
+  markdown-mode,
+  melpaBuild,
+  nix-update-script,
+  yasnippet,
+}:
+
+let
+  lspce-module = callPackage ./module.nix { };
+in
+melpaBuild {
+  pname = "lspce";
+  inherit (lspce-module) version src meta;
+
+  packageRequires = [
+    f
+    markdown-mode
+    yasnippet
+  ];
+
+  # to compile lspce.el, it needs lspce-module.so
+  files = ''(:defaults "${lib.getLib lspce-module}/lib/lspce-module.*")'';
+
+  passthru = {
+    inherit lspce-module;
+    updateScript = nix-update-script {
+      attrPath = "emacsPackages.lspce.lspce-module";
+      extraArgs = [ "--version=branch" ];
+    };
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/default.nix
deleted file mode 100644
index 430b8af291a4..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ elpaBuild, mu }:
-
-let
-  pname = "mu4e";
-  version = mu.mu4e.version;
-in
-elpaBuild {
-  inherit pname version;
-
-  src = mu.mu4e;
-
-  propagatedUserEnvPkgs = [ mu ];
-
-  dontUnpack = false;
-
-  # prepare a multi-file package tar archive according to info
-  # "(elisp) Multi-file Packages" for elpaBuild to install
-  postUnpack = ''
-    pushd mu-*-mu4e
-    local content_directory=${pname}-${version}
-    mkdir $content_directory
-    cp --verbose share/emacs/site-lisp/mu4e/*.el $content_directory/
-    rm --verbose --force $content_directory/mu4e-autoloads.el
-    cp --verbose share/info/* $content_directory/
-    src=$PWD/$content_directory.tar
-    tar --create --verbose --file=$src $content_directory
-    popd
-  '';
-
-  meta = mu.meta // {
-    description = "Full-featured e-mail client";
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
new file mode 100644
index 000000000000..430b8af291a4
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
@@ -0,0 +1,33 @@
+{ elpaBuild, mu }:
+
+let
+  pname = "mu4e";
+  version = mu.mu4e.version;
+in
+elpaBuild {
+  inherit pname version;
+
+  src = mu.mu4e;
+
+  propagatedUserEnvPkgs = [ mu ];
+
+  dontUnpack = false;
+
+  # prepare a multi-file package tar archive according to info
+  # "(elisp) Multi-file Packages" for elpaBuild to install
+  postUnpack = ''
+    pushd mu-*-mu4e
+    local content_directory=${pname}-${version}
+    mkdir $content_directory
+    cp --verbose share/emacs/site-lisp/mu4e/*.el $content_directory/
+    rm --verbose --force $content_directory/mu4e-autoloads.el
+    cp --verbose share/info/* $content_directory/
+    src=$PWD/$content_directory.tar
+    tar --create --verbose --file=$src $content_directory
+    popd
+  '';
+
+  meta = mu.meta // {
+    description = "Full-featured e-mail client";
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/default.nix
deleted file mode 100644
index 324db6dede1f..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  stdenv,
-  melpaBuild,
-  fetchFromGitHub,
-  hydra,
-  ivy,
-  pkg-config,
-  tclap,
-  unstableGitUpdater,
-  xapian,
-  # Configurable options
-  # Include pre-configured hydras
-  withHydra ? false,
-  # Include Ivy integration
-  withIvy ? false,
-}:
-
-let
-  pname = "notdeft";
-  version = "0-unstable-2021-12-04";
-
-  src = fetchFromGitHub {
-    owner = "hasu";
-    repo = "notdeft";
-    rev = "1b7054dcfc3547a7cafeb621552cec01d0540478";
-    hash = "sha256-LMMLJFVpmoE/y3MqrgY2fmsehmzk6TkLsVoHmFUxiSw=";
-  };
-
-  # Xapian bindings for NotDeft
-  notdeft-xapian = stdenv.mkDerivation {
-    pname = "notdeft-xapian";
-    inherit version src;
-
-    strictDeps = true;
-
-    nativeBuildInputs = [ pkg-config ];
-
-    buildInputs = [
-      tclap
-      xapian
-    ];
-
-    buildPhase = ''
-      runHook preBuild
-
-      $CXX -std=c++11 -o notdeft-xapian xapian/notdeft-xapian.cc -lxapian
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/bin
-      cp notdeft-xapian $out/bin
-
-      runHook postInstall
-    '';
-  };
-in
-melpaBuild {
-  inherit pname version src;
-
-  packageRequires = lib.optional withHydra hydra ++ lib.optional withIvy ivy;
-
-  postPatch = ''
-    substituteInPlace notdeft-xapian.el \
-      --replace 'defcustom notdeft-xapian-program nil' \
-                "defcustom notdeft-xapian-program \"${notdeft-xapian}/bin/notdeft-xapian\""
-  '';
-
-  files = ''
-    (:defaults
-     ${lib.optionalString withHydra ''"extras/notdeft-global-hydra.el"''}
-     ${lib.optionalString withHydra ''"extras/notdeft-mode-hydra.el"''}
-     ${lib.optionalString withIvy ''"extras/notdeft-ivy.el"''})
-  '';
-
-  passthru = {
-    inherit notdeft-xapian;
-    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-  };
-
-  meta = {
-    homepage = "https://tero.hasu.is/notdeft/";
-    description = "Fork of Deft that uses Xapian as a search engine";
-    maintainers = [ lib.maintainers.nessdoor ];
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
new file mode 100644
index 000000000000..324db6dede1f
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/notdeft/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  melpaBuild,
+  fetchFromGitHub,
+  hydra,
+  ivy,
+  pkg-config,
+  tclap,
+  unstableGitUpdater,
+  xapian,
+  # Configurable options
+  # Include pre-configured hydras
+  withHydra ? false,
+  # Include Ivy integration
+  withIvy ? false,
+}:
+
+let
+  pname = "notdeft";
+  version = "0-unstable-2021-12-04";
+
+  src = fetchFromGitHub {
+    owner = "hasu";
+    repo = "notdeft";
+    rev = "1b7054dcfc3547a7cafeb621552cec01d0540478";
+    hash = "sha256-LMMLJFVpmoE/y3MqrgY2fmsehmzk6TkLsVoHmFUxiSw=";
+  };
+
+  # Xapian bindings for NotDeft
+  notdeft-xapian = stdenv.mkDerivation {
+    pname = "notdeft-xapian";
+    inherit version src;
+
+    strictDeps = true;
+
+    nativeBuildInputs = [ pkg-config ];
+
+    buildInputs = [
+      tclap
+      xapian
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      $CXX -std=c++11 -o notdeft-xapian xapian/notdeft-xapian.cc -lxapian
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/bin
+      cp notdeft-xapian $out/bin
+
+      runHook postInstall
+    '';
+  };
+in
+melpaBuild {
+  inherit pname version src;
+
+  packageRequires = lib.optional withHydra hydra ++ lib.optional withIvy ivy;
+
+  postPatch = ''
+    substituteInPlace notdeft-xapian.el \
+      --replace 'defcustom notdeft-xapian-program nil' \
+                "defcustom notdeft-xapian-program \"${notdeft-xapian}/bin/notdeft-xapian\""
+  '';
+
+  files = ''
+    (:defaults
+     ${lib.optionalString withHydra ''"extras/notdeft-global-hydra.el"''}
+     ${lib.optionalString withHydra ''"extras/notdeft-mode-hydra.el"''}
+     ${lib.optionalString withIvy ''"extras/notdeft-ivy.el"''})
+  '';
+
+  passthru = {
+    inherit notdeft-xapian;
+    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+  };
+
+  meta = {
+    homepage = "https://tero.hasu.is/notdeft/";
+    description = "Fork of Deft that uses Xapian as a search engine";
+    maintainers = [ lib.maintainers.nessdoor ];
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ott-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ott-mode/default.nix
deleted file mode 100644
index ac208e29dbf4..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ott-mode/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ melpaBuild, ott }:
-
-melpaBuild {
-  pname = "ott-mode";
-
-  inherit (ott) src version;
-
-  files = ''("emacs/*.el")'';
-
-  postPatch = ''
-    pushd emacs
-    echo ";;; ott-mode.el ---" > tmp.el
-    cat ott-mode.el >> tmp.el
-    mv tmp.el ott-mode.el
-    popd
-  '';
-
-  meta = {
-    description = "Emacs ott mode (from ott sources)";
-    inherit (ott.meta) homepage license;
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ott-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ott-mode/package.nix
new file mode 100644
index 000000000000..ac208e29dbf4
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ott-mode/package.nix
@@ -0,0 +1,22 @@
+{ melpaBuild, ott }:
+
+melpaBuild {
+  pname = "ott-mode";
+
+  inherit (ott) src version;
+
+  files = ''("emacs/*.el")'';
+
+  postPatch = ''
+    pushd emacs
+    echo ";;; ott-mode.el ---" > tmp.el
+    cat ott-mode.el >> tmp.el
+    mv tmp.el ott-mode.el
+    popd
+  '';
+
+  meta = {
+    description = "Emacs ott mode (from ott sources)";
+    inherit (ott.meta) homepage license;
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/default.nix
deleted file mode 100644
index 51c4fb1f8b1f..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  fetchurl
-}:
-
-let
-  pname = "pod-mode";
-  version = "1.04";
-
-  src = fetchurl {
-    url = "mirror://cpan/authors/id/F/FL/FLORA/pod-mode-${version}.tar.gz";
-    hash = "sha256-W4ejlTnBKOCQWysRzrXUQwV2gFHeFpbpKkapWT2cIPM=";
-  };
-in
-melpaBuild {
-  inherit pname version src;
-
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  postInstall = ''
-    mkdir -p ''${!outputDoc}/share/doc/pod-mode/
-    install -Dm644 -t ''${!outputDoc}/share/doc/pod-mode/ $sourceRoot/ChangeLog $sourceRoot/README
-  '';
-
-  meta = {
-    homepage = "https://metacpan.org/dist/pod-mode";
-    description = "Major mode for editing .pod-files";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ qyliss ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/package.nix
new file mode 100644
index 000000000000..51c4fb1f8b1f
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  melpaBuild,
+  fetchurl
+}:
+
+let
+  pname = "pod-mode";
+  version = "1.04";
+
+  src = fetchurl {
+    url = "mirror://cpan/authors/id/F/FL/FLORA/pod-mode-${version}.tar.gz";
+    hash = "sha256-W4ejlTnBKOCQWysRzrXUQwV2gFHeFpbpKkapWT2cIPM=";
+  };
+in
+melpaBuild {
+  inherit pname version src;
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  postInstall = ''
+    mkdir -p ''${!outputDoc}/share/doc/pod-mode/
+    install -Dm644 -t ''${!outputDoc}/share/doc/pod-mode/ $sourceRoot/ChangeLog $sourceRoot/README
+  '';
+
+  meta = {
+    homepage = "https://metacpan.org/dist/pod-mode";
+    description = "Major mode for editing .pod-files";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ qyliss ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/default.nix
deleted file mode 100644
index 41ce7957e758..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  melpaBuild,
-  js2-mode,
-}:
-
-melpaBuild {
-  pname = "prisma-mode";
-  version = "0-unstable-2021-12-07";
-
-  packageRequires = [ js2-mode ];
-
-  src = fetchFromGitHub {
-    owner = "pimeys";
-    repo = "emacs-prisma-mode";
-    rev = "5283ca7403bcb21ca0cac8ecb063600752dfd9d4";
-    hash = "sha256-DJJfjbu27Gi7Nzsa1cdi8nIQowKH8ZxgQBwfXLB0Q/I=";
-  };
-
-  meta = {
-    description = "Major mode for Prisma Schema Language";
-    license = lib.licenses.gpl2Only;
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/package.nix
new file mode 100644
index 000000000000..41ce7957e758
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prisma-mode/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  melpaBuild,
+  js2-mode,
+}:
+
+melpaBuild {
+  pname = "prisma-mode";
+  version = "0-unstable-2021-12-07";
+
+  packageRequires = [ js2-mode ];
+
+  src = fetchFromGitHub {
+    owner = "pimeys";
+    repo = "emacs-prisma-mode";
+    rev = "5283ca7403bcb21ca0cac8ecb063600752dfd9d4";
+    hash = "sha256-DJJfjbu27Gi7Nzsa1cdi8nIQowKH8ZxgQBwfXLB0Q/I=";
+  };
+
+  meta = {
+    description = "Major mode for Prisma Schema Language";
+    license = lib.licenses.gpl2Only;
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog-mode/package.nix
new file mode 100644
index 000000000000..41c9363fbf4a
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog-mode/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  melpaBuild,
+  fetchurl,
+}:
+
+melpaBuild {
+  pname = "prolog-mode";
+  ename = "prolog";
+  version = "1.28";
+
+  src = fetchurl {
+    url = "https://bruda.ca/_media/emacs/prolog.el";
+    hash = "sha256-ZzIDFQWPq1vI9z3btgsHgn0axN6uRQn9Tt8TnqGybOk=";
+  };
+
+  postPatch = ''
+    substituteInPlace prolog.el \
+      --replace-fail ";; prolog.el ---" ";;; prolog.el ---"
+  '';
+
+  meta = {
+    homepage = "https://bruda.ca/emacs/prolog_mode_for_emacs/";
+    description = "Prolog mode for Emacs";
+    license = lib.licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog/default.nix
deleted file mode 100644
index 41c9363fbf4a..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/prolog/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  fetchurl,
-}:
-
-melpaBuild {
-  pname = "prolog-mode";
-  ename = "prolog";
-  version = "1.28";
-
-  src = fetchurl {
-    url = "https://bruda.ca/_media/emacs/prolog.el";
-    hash = "sha256-ZzIDFQWPq1vI9z3btgsHgn0axN6uRQn9Tt8TnqGybOk=";
-  };
-
-  postPatch = ''
-    substituteInPlace prolog.el \
-      --replace-fail ";; prolog.el ---" ";;; prolog.el ---"
-  '';
-
-  meta = {
-    homepage = "https://bruda.ca/emacs/prolog_mode_for_emacs/";
-    description = "Prolog mode for Emacs";
-    license = lib.licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix
deleted file mode 100644
index aee5c8ba2dbf..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  fetchFromGitHub,
-  gitUpdater,
-}:
-
-let
-  version = "1.4";
-in
-melpaBuild {
-  pname = "rect-mark";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "emacsmirror";
-    repo = "rect-mark";
-    rev = version;
-    hash = "sha256-/8T1VTYkKUxlNWXuuS54S5jpl4UxJBbgSuWc17a/VyM=";
-  };
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    homepage = "http://emacswiki.org/emacs/RectangleMark";
-    description = "Mark a rectangle of text with highlighting";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/package.nix
new file mode 100644
index 000000000000..aee5c8ba2dbf
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/rect-mark/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+
+let
+  version = "1.4";
+in
+melpaBuild {
+  pname = "rect-mark";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "emacsmirror";
+    repo = "rect-mark";
+    rev = version;
+    hash = "sha256-/8T1VTYkKUxlNWXuuS54S5jpl4UxJBbgSuWc17a/VyM=";
+  };
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    homepage = "http://emacswiki.org/emacs/RectangleMark";
+    description = "Mark a rectangle of text with highlighting";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/default.nix
deleted file mode 100644
index f21e79c8f33d..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchurl, emacs, lib }:
-
-stdenv.mkDerivation rec {
-  pname = "session-management-for-emacs";
-  version = "2.2a";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/emacs-session/session-${version}.tar.gz";
-    sha256 = "37dfba7420b5164eab90dafa9e8bf9a2c8f76505fe2fefa14a64e81fa76d0144";
-  };
-
-  buildInputs = [ emacs ];
-
-  installPhase = ''
-    mkdir -p "$out/share/emacs/site-lisp"
-    cp lisp/*.el "$out/share/emacs/site-lisp/"
-  '';
-
-  meta = with lib; {
-    /* installation: add to your ~/.emacs
-      (require 'session)
-      (add-hook 'after-init-hook 'session-initialize)
-    */
-    description = "Small session management for emacs";
-    homepage = "https://emacs-session.sourceforge.net/";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
new file mode 100644
index 000000000000..f21e79c8f33d
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, emacs, lib }:
+
+stdenv.mkDerivation rec {
+  pname = "session-management-for-emacs";
+  version = "2.2a";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/emacs-session/session-${version}.tar.gz";
+    sha256 = "37dfba7420b5164eab90dafa9e8bf9a2c8f76505fe2fefa14a64e81fa76d0144";
+  };
+
+  buildInputs = [ emacs ];
+
+  installPhase = ''
+    mkdir -p "$out/share/emacs/site-lisp"
+    cp lisp/*.el "$out/share/emacs/site-lisp/"
+  '';
+
+  meta = with lib; {
+    /* installation: add to your ~/.emacs
+      (require 'session)
+      (add-hook 'after-init-hook 'session-initialize)
+    */
+    description = "Small session management for emacs";
+    homepage = "https://emacs-session.sourceforge.net/";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
deleted file mode 100644
index 7cf5a63f4b6c..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  fetchFromGitHub,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "sunrise-commander";
-  ename = "sunrise";
-  version = "0-unstable-2021-09-27";
-
-  src = fetchFromGitHub {
-    owner = "sunrise-commander";
-    repo = "sunrise-commander";
-    rev = "16e6df7e86c7a383fb4400fae94af32baf9cb24e";
-    hash = "sha256-D36qiRi5OTZrBtJ/bD/javAWizZ8NLlC/YP4rdLCSsw=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-
-  meta = {
-    homepage = "https://github.com/sunrise-commander/sunrise-commander/";
-    description = "Orthodox (two-pane) file manager for Emacs";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.AndersonTorres ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/package.nix
new file mode 100644
index 000000000000..7cf5a63f4b6c
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "sunrise-commander";
+  ename = "sunrise";
+  version = "0-unstable-2021-09-27";
+
+  src = fetchFromGitHub {
+    owner = "sunrise-commander";
+    repo = "sunrise-commander";
+    rev = "16e6df7e86c7a383fb4400fae94af32baf9cb24e";
+    hash = "sha256-D36qiRi5OTZrBtJ/bD/javAWizZ8NLlC/YP4rdLCSsw=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    homepage = "https://github.com/sunrise-commander/sunrise-commander/";
+    description = "Orthodox (two-pane) file manager for Emacs";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.AndersonTorres ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sv-kalender/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sv-kalender/default.nix
deleted file mode 100644
index 0227fcefc152..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sv-kalender/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  lib,
-  fetchurl,
-  melpaBuild,
-}:
-
-melpaBuild {
-  pname = "sv-kalender";
-  version = "1.11";
-
-  src = fetchurl {
-    url = "https://raw.githubusercontent.com/emacsmirror/emacswiki.org/ec4fa36bdba5d2c5c4f5e0400a70768c10e969e8/sv-kalender.el";
-    hash = "sha256-VXz3pO6N94XM8FzLSAoYrj3NEh4wp0UiuG6ad8M7nVU=";
-  };
-
-  meta = {
-    homepage = "https://www.emacswiki.org/emacs/sv-kalender.el";
-    description = "Swedish calendar for Emacs";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.rycee ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sv-kalender/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sv-kalender/package.nix
new file mode 100644
index 000000000000..0227fcefc152
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sv-kalender/package.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchurl,
+  melpaBuild,
+}:
+
+melpaBuild {
+  pname = "sv-kalender";
+  version = "1.11";
+
+  src = fetchurl {
+    url = "https://raw.githubusercontent.com/emacsmirror/emacswiki.org/ec4fa36bdba5d2c5c4f5e0400a70768c10e969e8/sv-kalender.el";
+    hash = "sha256-VXz3pO6N94XM8FzLSAoYrj3NEh4wp0UiuG6ad8M7nVU=";
+  };
+
+  meta = {
+    homepage = "https://www.emacswiki.org/emacs/sv-kalender.el";
+    description = "Swedish calendar for Emacs";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.rycee ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/default.nix
deleted file mode 100644
index af720337ff05..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ pkgs, lib }:
-
-let
-  libExt = pkgs.stdenv.hostPlatform.extensions.sharedLibrary;
-  grammarToAttrSet = drv:
-    {
-      name = "lib/lib${lib.strings.removeSuffix "-grammar" (lib.strings.getName drv)}${libExt}";
-      path = "${drv}/parser";
-    };
-
-  # Usage:
-  # treesit-grammars.with-grammars (p: [ p.tree-sitter-bash p.tree-sitter-c ... ])
-  with-grammars = fn: pkgs.linkFarm "emacs-treesit-grammars"
-    (map grammarToAttrSet (fn pkgs.tree-sitter.builtGrammars));
-in
-{
-  inherit with-grammars;
-
-  with-all-grammars = with-grammars builtins.attrValues;
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix
new file mode 100644
index 000000000000..af720337ff05
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix
@@ -0,0 +1,20 @@
+{ pkgs, lib }:
+
+let
+  libExt = pkgs.stdenv.hostPlatform.extensions.sharedLibrary;
+  grammarToAttrSet = drv:
+    {
+      name = "lib/lib${lib.strings.removeSuffix "-grammar" (lib.strings.getName drv)}${libExt}";
+      path = "${drv}/parser";
+    };
+
+  # Usage:
+  # treesit-grammars.with-grammars (p: [ p.tree-sitter-bash p.tree-sitter-c ... ])
+  with-grammars = fn: pkgs.linkFarm "emacs-treesit-grammars"
+    (map grammarToAttrSet (fn pkgs.tree-sitter.builtGrammars));
+in
+{
+  inherit with-grammars;
+
+  with-all-grammars = with-grammars builtins.attrValues;
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/default.nix
deleted file mode 100644
index d69a2f16247b..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ lib
-, symlinkJoin
-, melpaBuild
-, fetchFromGitHub
-, rustPlatform
-
-, runtimeShell
-, writeScript
-, python3
-, nix-prefetch-github
-, nix
-}:
-
-let
-
-  srcMeta = lib.importJSON ./src.json;
-  inherit (srcMeta) version;
-
-  src = fetchFromGitHub srcMeta.src;
-
-  tsc = melpaBuild {
-    inherit src;
-    inherit version;
-
-    pname = "tsc";
-
-    sourceRoot = "${src.name}/core";
-  };
-
-  tsc-dyn = rustPlatform.buildRustPackage {
-    inherit version;
-    inherit src;
-
-    pname = "tsc-dyn";
-
-    nativeBuildInputs = [ rustPlatform.bindgenHook ];
-    sourceRoot = "${src.name}/core";
-
-    postInstall = ''
-      LIB=($out/lib/libtsc_dyn.*)
-      TSC_PATH=$out/share/emacs/site-lisp/elpa/tsc-${version}
-      install -d $TSC_PATH
-      install -m444 $out/lib/libtsc_dyn.* $TSC_PATH/''${LIB/*libtsc_/tsc-}
-      echo -n $version > $TSC_PATH/DYN-VERSION
-      rm -r $out/lib
-    '';
-
-    inherit (srcMeta) cargoHash;
-  };
-
-in symlinkJoin {
-  name = "tsc-${version}";
-  paths = [ tsc tsc-dyn ];
-
-  passthru = {
-    updateScript = let
-      pythonEnv = python3.withPackages(ps: [ ps.requests ]);
-    in writeScript "tsc-update" ''
-      #!${runtimeShell}
-      set -euo pipefail
-      export PATH=${lib.makeBinPath [
-        nix-prefetch-github
-        nix
-        pythonEnv
-      ]}:$PATH
-      exec python3 ${builtins.toString ./update.py} ${builtins.toString ./.}
-    '';
-  };
-
-  meta = {
-    description = "Core APIs of the Emacs binding for tree-sitter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pimeys ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix
new file mode 100644
index 000000000000..d69a2f16247b
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/tsc/package.nix
@@ -0,0 +1,75 @@
+{ lib
+, symlinkJoin
+, melpaBuild
+, fetchFromGitHub
+, rustPlatform
+
+, runtimeShell
+, writeScript
+, python3
+, nix-prefetch-github
+, nix
+}:
+
+let
+
+  srcMeta = lib.importJSON ./src.json;
+  inherit (srcMeta) version;
+
+  src = fetchFromGitHub srcMeta.src;
+
+  tsc = melpaBuild {
+    inherit src;
+    inherit version;
+
+    pname = "tsc";
+
+    sourceRoot = "${src.name}/core";
+  };
+
+  tsc-dyn = rustPlatform.buildRustPackage {
+    inherit version;
+    inherit src;
+
+    pname = "tsc-dyn";
+
+    nativeBuildInputs = [ rustPlatform.bindgenHook ];
+    sourceRoot = "${src.name}/core";
+
+    postInstall = ''
+      LIB=($out/lib/libtsc_dyn.*)
+      TSC_PATH=$out/share/emacs/site-lisp/elpa/tsc-${version}
+      install -d $TSC_PATH
+      install -m444 $out/lib/libtsc_dyn.* $TSC_PATH/''${LIB/*libtsc_/tsc-}
+      echo -n $version > $TSC_PATH/DYN-VERSION
+      rm -r $out/lib
+    '';
+
+    inherit (srcMeta) cargoHash;
+  };
+
+in symlinkJoin {
+  name = "tsc-${version}";
+  paths = [ tsc tsc-dyn ];
+
+  passthru = {
+    updateScript = let
+      pythonEnv = python3.withPackages(ps: [ ps.requests ]);
+    in writeScript "tsc-update" ''
+      #!${runtimeShell}
+      set -euo pipefail
+      export PATH=${lib.makeBinPath [
+        nix-prefetch-github
+        nix
+        pythonEnv
+      ]}:$PATH
+      exec python3 ${builtins.toString ./update.py} ${builtins.toString ./.}
+    '';
+  };
+
+  meta = {
+    description = "Core APIs of the Emacs binding for tree-sitter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pimeys ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/urweb-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/urweb-mode/default.nix
deleted file mode 100644
index d5b597bdf47b..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/urweb-mode/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  urweb,
-  cl-lib,
-  flycheck,
-}:
-
-melpaBuild {
-  pname = "urweb-mode";
-
-  inherit (urweb) src version;
-
-  packageRequires = [
-    cl-lib
-    flycheck
-  ];
-
-  files = ''("src/elisp/*.el")'';
-
-  dontConfigure = true;
-
-  meta = {
-    description = "Major mode for editing Ur/Web";
-    inherit (urweb.meta) license homepage;
-    maintainers = [ lib.maintainers.sternenseemann ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/urweb-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/urweb-mode/package.nix
new file mode 100644
index 000000000000..d5b597bdf47b
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/urweb-mode/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  melpaBuild,
+  urweb,
+  cl-lib,
+  flycheck,
+}:
+
+melpaBuild {
+  pname = "urweb-mode";
+
+  inherit (urweb) src version;
+
+  packageRequires = [
+    cl-lib
+    flycheck
+  ];
+
+  files = ''("src/elisp/*.el")'';
+
+  dontConfigure = true;
+
+  meta = {
+    description = "Major mode for editing Ur/Web";
+    inherit (urweb.meta) license homepage;
+    maintainers = [ lib.maintainers.sternenseemann ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/default.nix
deleted file mode 100644
index 593dac257976..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  avy,
-  bind-key,
-  cl-lib,
-  company,
-  company-quickhelp,
-  default-text-scale,
-  f,
-  fetchFromGitHub,
-  helm,
-  json-rpc-server,
-  melpaBuild,
-  nav-flash,
-  porthole,
-  unstableGitUpdater,
-  yasnippet,
-}:
-
-melpaBuild {
-  pname = "voicemacs";
-  version = "0-unstable-2022-02-16";
-
-  src = fetchFromGitHub {
-    owner = "jcaw";
-    repo = "voicemacs";
-    rev = "d91de2a31c68ab083172ade2451419d6bd7bb389";
-    hash = "sha256-/MBB2R9/V0aYZp15e0vx+67ijCPp2iPlgxe262ldmtc=";
-  };
-
-  patches = [
-    ./0000-add-missing-require.patch
-  ];
-
-  packageRequires = [
-    avy
-    bind-key
-    cl-lib
-    company
-    company-quickhelp
-    default-text-scale
-    f
-    helm
-    json-rpc-server
-    nav-flash
-    porthole
-    yasnippet
-  ];
-
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-
-  meta = {
-    homepage = "https://github.com/jcaw/voicemacs/";
-    description = "Set of utilities for controlling Emacs by voice";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/package.nix
new file mode 100644
index 000000000000..593dac257976
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  avy,
+  bind-key,
+  cl-lib,
+  company,
+  company-quickhelp,
+  default-text-scale,
+  f,
+  fetchFromGitHub,
+  helm,
+  json-rpc-server,
+  melpaBuild,
+  nav-flash,
+  porthole,
+  unstableGitUpdater,
+  yasnippet,
+}:
+
+melpaBuild {
+  pname = "voicemacs";
+  version = "0-unstable-2022-02-16";
+
+  src = fetchFromGitHub {
+    owner = "jcaw";
+    repo = "voicemacs";
+    rev = "d91de2a31c68ab083172ade2451419d6bd7bb389";
+    hash = "sha256-/MBB2R9/V0aYZp15e0vx+67ijCPp2iPlgxe262ldmtc=";
+  };
+
+  patches = [
+    ./0000-add-missing-require.patch
+  ];
+
+  packageRequires = [
+    avy
+    bind-key
+    cl-lib
+    company
+    company-quickhelp
+    default-text-scale
+    f
+    helm
+    json-rpc-server
+    nav-flash
+    porthole
+    yasnippet
+  ];
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    homepage = "https://github.com/jcaw/voicemacs/";
+    description = "Set of utilities for controlling Emacs by voice";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix
deleted file mode 100644
index e4bb260d14b4..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  melpaBuild,
-  fetchFromGitHub,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "wat-mode";
-  version = "0-unstable-2022-07-13";
-
-  src = fetchFromGitHub {
-    owner = "devonsparks";
-    repo = "wat-mode";
-    rev = "46b4df83e92c585295d659d049560dbf190fe501";
-    hash = "sha256-jV5V3TRY+D3cPSz3yFwVWn9yInhGOYIaUTPEhsOBxto=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
-
-  meta = {
-    homepage = "https://github.com/devonsparks/wat-mode";
-    description = "Emacs major mode for WebAssembly's text format";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ nagy ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix
new file mode 100644
index 000000000000..e4bb260d14b4
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/wat-mode/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "wat-mode";
+  version = "0-unstable-2022-07-13";
+
+  src = fetchFromGitHub {
+    owner = "devonsparks";
+    repo = "wat-mode";
+    rev = "46b4df83e92c585295d659d049560dbf190fe501";
+    hash = "sha256-jV5V3TRY+D3cPSz3yFwVWn9yInhGOYIaUTPEhsOBxto=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+
+  meta = {
+    homepage = "https://github.com/devonsparks/wat-mode";
+    description = "Emacs major mode for WebAssembly's text format";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nagy ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/xapian-lite/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/xapian-lite/default.nix
deleted file mode 100644
index afd1ddb0fbeb..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/xapian-lite/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, emacs, fetchFromSourcehut, xapian }:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "xapian-lite";
-  version = "2.0.0";
-
-  src = fetchFromSourcehut {
-    owner = "~casouri";
-    repo = "xapian-lite";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-uFO5yxPHIUJjT3OV2hZKp7KgT3l73W95X2SAz6vhCpI=";
-    domain = "sr.ht";
-  };
-
-  preBuild = ''
-    rm emacs-module.h
-  '';
-
-  buildInputs = [ xapian emacs ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 -t $out/share/emacs/site-lisp/ xapian-lite${stdenv.targetPlatform.extensions.sharedLibrary}
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://git.sr.ht/~casouri/xapian-lite";
-    description = "Minimal Emacs dynamic module for Xapian";
-    maintainers = [ lib.maintainers.kotatsuyaki ];
-    license = lib.licenses.gpl3Plus;
-    inherit (emacs.meta) platforms;
-  };
-})
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/xapian-lite/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/xapian-lite/package.nix
new file mode 100644
index 000000000000..afd1ddb0fbeb
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/xapian-lite/package.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, emacs, fetchFromSourcehut, xapian }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xapian-lite";
+  version = "2.0.0";
+
+  src = fetchFromSourcehut {
+    owner = "~casouri";
+    repo = "xapian-lite";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-uFO5yxPHIUJjT3OV2hZKp7KgT3l73W95X2SAz6vhCpI=";
+    domain = "sr.ht";
+  };
+
+  preBuild = ''
+    rm emacs-module.h
+  '';
+
+  buildInputs = [ xapian emacs ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 -t $out/share/emacs/site-lisp/ xapian-lite${stdenv.targetPlatform.extensions.sharedLibrary}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://git.sr.ht/~casouri/xapian-lite";
+    description = "Minimal Emacs dynamic module for Xapian";
+    maintainers = [ lib.maintainers.kotatsuyaki ];
+    license = lib.licenses.gpl3Plus;
+    inherit (emacs.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix
deleted file mode 100644
index 2981cb8f4711..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  lib,
-  fetchurl,
-  melpaBuild,
-}:
-
-melpaBuild {
-  pname = "yes-no";
-  version = "0-unstable-2017-10-01";
-
-  src = fetchurl {
-    url = "https://raw.githubusercontent.com/emacsmirror/emacswiki.org/143bcaeb679a8fa8a548e92a5a9d5c2baff50d9c/yes-no.el";
-    hash = "sha256-ceCOBFfixmGVB3kaSvOv1YZThC2pleYnS8gXhLrjhA8=";
-  };
-
-  meta = {
-    homepage = "https://www.emacswiki.org/emacs/yes-no.el";
-    description = "Specify use of `y-or-n-p' or `yes-or-no-p' on a case-by-case basis";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ jcs090218 ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/package.nix
new file mode 100644
index 000000000000..2981cb8f4711
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/package.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchurl,
+  melpaBuild,
+}:
+
+melpaBuild {
+  pname = "yes-no";
+  version = "0-unstable-2017-10-01";
+
+  src = fetchurl {
+    url = "https://raw.githubusercontent.com/emacsmirror/emacswiki.org/143bcaeb679a8fa8a548e92a5a9d5c2baff50d9c/yes-no.el";
+    hash = "sha256-ceCOBFfixmGVB3kaSvOv1YZThC2pleYnS8gXhLrjhA8=";
+  };
+
+  meta = {
+    homepage = "https://www.emacswiki.org/emacs/yes-no.el";
+    description = "Specify use of `y-or-n-p' or `yes-or-no-p' on a case-by-case basis";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jcs090218 ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/youtube-dl/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/youtube-dl/default.nix
deleted file mode 100644
index d3e5a5cfbbb3..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/youtube-dl/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  melpaBuild,
-  unstableGitUpdater,
-}:
-
-melpaBuild {
-  pname = "youtube-dl";
-  version = "1.0-unstable-2018-10-12";
-
-  src = fetchFromGitHub {
-    owner = "skeeto";
-    repo = "youtube-dl-emacs";
-    rev = "af877b5bc4f01c04fccfa7d47a2c328926f20ef4";
-    hash = "sha256-Etl95rcoRACDPjcTPQqYK2L+w8OZbOrTrRT0JadMdH4=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Emacs youtube-dl download manager";
-    homepage = "https://github.com/skeeto/youtube-dl-emacs";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ leungbk ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/youtube-dl/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/youtube-dl/package.nix
new file mode 100644
index 000000000000..d3e5a5cfbbb3
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/youtube-dl/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  melpaBuild,
+  unstableGitUpdater,
+}:
+
+melpaBuild {
+  pname = "youtube-dl";
+  version = "1.0-unstable-2018-10-12";
+
+  src = fetchFromGitHub {
+    owner = "skeeto";
+    repo = "youtube-dl-emacs";
+    rev = "af877b5bc4f01c04fccfa7d47a2c328926f20ef4";
+    hash = "sha256-Etl95rcoRACDPjcTPQqYK2L+w8OZbOrTrRT0JadMdH4=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Emacs youtube-dl download manager";
+    homepage = "https://github.com/skeeto/youtube-dl-emacs";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ leungbk ];
+  };
+}
