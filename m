From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacsPackages.copilot: Configure nix-installed copilot-node-server
Date: Thu, 02 Jan 2025 13:32:56 +0000
Message-ID: <370235.patch.46646c300383@nixpkgs.nixlore.dev>
In-Reply-To: <370235@nixpkgs.nixlore.dev>
References: <370235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370235/commits/46646c3003838f77555619b3d505188b3cc43401
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, the copilot Emacs package searches for "copilot-node-server"
in PATH. If copilot-node-server isn't found, the package downloads and
installs it automatically. All of that isn't compatible with the Nix
way of doing things.

This commit configures the package so the package gets the
copilot-node-server from Nix.

Co-authored-by: Lin Jian <me@linj.tech>
---
 .../manual-packages/copilot/package.nix            |  7 +++++++
 .../copilot/specify-copilot-install-dir.patch      | 14 ++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/specify-copilot-install-dir.patch

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
index 438f1a8ae101..2c6bbd7fb465 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
@@ -4,9 +4,11 @@
   editorconfig,
   f,
   fetchFromGitHub,
+  replaceVars,
   nodejs,
   s,
   melpaBuild,
+  copilot-node-server,
 }:
 melpaBuild {
   pname = "copilot";
@@ -21,6 +23,11 @@ melpaBuild {
 
   files = ''(:defaults "dist")'';
 
+  patches = [
+    (replaceVars ./specify-copilot-install-dir.patch {
+      copilot-node-server = copilot-node-server;
+    })
+  ];
   packageRequires = [
     dash
     editorconfig
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/specify-copilot-install-dir.patch b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/specify-copilot-install-dir.patch
new file mode 100644
index 000000000000..c10f19133cac
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/specify-copilot-install-dir.patch
@@ -0,0 +1,14 @@
+diff --git a/copilot.el b/copilot.el
+index f1f5e51..ddf2b5b 100644
+--- a/copilot.el
++++ b/copilot.el
+@@ -132,8 +132,7 @@ (defcustom copilot-indentation-alist
+ (defconst copilot-server-package-name "copilot-node-server"
+   "The name of the package to install copilot server.")
+ 
+-(defcustom copilot-install-dir (expand-file-name
+-                                (locate-user-emacs-file (f-join ".cache" "copilot")))
++(defcustom copilot-install-dir "@copilot-node-server@"
+   "Directory in which the servers will be installed."
+   :risky t
+   :type 'directory
