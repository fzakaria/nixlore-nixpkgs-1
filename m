From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.consult-gh: use the correct gh
Date: Sat, 17 Aug 2024 16:54:25 +0000
Message-ID: <335423.patch.b48a3a89fad3@nixpkgs.nixlore.dev>
In-Reply-To: <335423@nixpkgs.nixlore.dev>
References: <335423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335423/commits/b48a3a89fad3674dfe4f0264fd6d72ff1e953da0
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also a MELPA package called gh.
---
 .../emacs/elisp-packages/manual-packages.nix  |  4 ++
 .../manual-packages/consult-gh/default.nix    | 41 +++++++++++++++++++
 .../manual-packages/consult-gh/package.nix    | 41 -------------------
 3 files changed, 45 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 34469eb19628..b6ac04e44502 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -15,6 +15,10 @@ lib.packagesFromDirectoryRecursive {
     inherit (pkgs) codeium;
   };
 
+  consult-gh = callPackage ./manual-packages/consult-gh {
+    inherit (pkgs) gh;
+  };
+
   lsp-bridge = callPackage ./manual-packages/lsp-bridge {
     inherit (pkgs) basedpyright git go gopls python3;
   };
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
new file mode 100644
index 000000000000..7b6c33915d7c
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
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
+  version = "1.0-unstable-2024-08-11";
+
+  src = fetchFromGitHub {
+    owner = "armindarvish";
+    repo = "consult-gh";
+    rev = "640d4b9c71aa6dfff4f29c0207cc02316f1d61c8";
+    hash = "sha256-hFHex4cUAP1U5aK1bfa+va1jiWS8tRqtnMGxr17NWio=";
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
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/package.nix
deleted file mode 100644
index 7b6c33915d7c..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/package.nix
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
-  version = "1.0-unstable-2024-08-11";
-
-  src = fetchFromGitHub {
-    owner = "armindarvish";
-    repo = "consult-gh";
-    rev = "640d4b9c71aa6dfff4f29c0207cc02316f1d61c8";
-    hash = "sha256-hFHex4cUAP1U5aK1bfa+va1jiWS8tRqtnMGxr17NWio=";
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
