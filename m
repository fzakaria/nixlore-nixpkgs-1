From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.copilot: 0.1.27->0.2.0
Date: Sat, 26 Apr 2025 04:46:12 +0000
Message-ID: <401943.patch.75a259acd186@nixpkgs.nixlore.dev>
In-Reply-To: <401943@nixpkgs.nixlore.dev>
References: <401943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401943/commits/75a259acd1866fdb7bdc0b72e0c1cc19fa4697b6
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The backend server switched from an old version of copilot-node-server
to the latest of copilot-language-server.
---
 .../manual-packages/copilot/package.nix       | 40 +++++++------------
 .../copilot/specify-copilot-install-dir.patch | 14 -------
 2 files changed, 14 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/specify-copilot-install-dir.patch

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
index 86109b57a2ac..4d53cecada38 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
@@ -4,48 +4,36 @@
   editorconfig,
   f,
   fetchFromGitHub,
-  replaceVars,
+  jsonrpc,
   nodejs,
   s,
   melpaBuild,
-  copilot-node-server,
+  copilot-language-server,
 }:
-let
-  # The Emacs package isn't compatible with the latest
-  # copilot-node-server so we have to set a specific revision
-  # https://github.com/copilot-emacs/copilot.el/issues/344
-  pinned-copilot-node-server = copilot-node-server.overrideAttrs (old: rec {
-    version = "1.27.0";
-    src = fetchFromGitHub {
-      owner = "jfcherng";
-      repo = "copilot-node-server";
-      rev = version;
-      hash = "sha256-Ds2agoO7LBXI2M1dwvifQyYJ3F9fm9eV2Kmm7WITgyo=";
-    };
-  });
-in
-melpaBuild {
+melpaBuild (finalAttrs: {
   pname = "copilot";
-  version = "0-unstable-2024-12-28";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "copilot-emacs";
     repo = "copilot.el";
-    rev = "c5dfa99f05878db5e6a6a378dc7ed09f11e803d4";
-    sha256 = "sha256-FzI08AW7a7AleEM7kSQ8LsWsDYID8SW1SmSN6/mIB/A=";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-hIA+qdWoOJI9/hqBUSHhmh+jjzDnPiZkIzszCPuQxd0=";
   };
 
   files = ''(:defaults "dist")'';
 
-  patches = [
-    (replaceVars ./specify-copilot-install-dir.patch {
-      copilot-node-server = pinned-copilot-node-server;
-    })
-  ];
+  postPatch = ''
+    substituteInPlace copilot.el \
+      --replace-fail "defcustom copilot-server-executable \"copilot-language-server\"" \
+                     "defcustom copilot-server-executable \"${lib.getExe copilot-language-server}\""
+  '';
+
   packageRequires = [
     dash
     editorconfig
     f
+    jsonrpc
     s
   ];
 
@@ -64,4 +52,4 @@ melpaBuild {
       "x86_64-windows"
     ];
   };
-}
+})
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/specify-copilot-install-dir.patch b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/specify-copilot-install-dir.patch
deleted file mode 100644
index c10f19133cac..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/specify-copilot-install-dir.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/copilot.el b/copilot.el
-index f1f5e51..ddf2b5b 100644
---- a/copilot.el
-+++ b/copilot.el
-@@ -132,8 +132,7 @@ (defcustom copilot-indentation-alist
- (defconst copilot-server-package-name "copilot-node-server"
-   "The name of the package to install copilot server.")
- 
--(defcustom copilot-install-dir (expand-file-name
--                                (locate-user-emacs-file (f-join ".cache" "copilot")))
-+(defcustom copilot-install-dir "@copilot-node-server@"
-   "Directory in which the servers will be installed."
-   :risky t
-   :type 'directory
