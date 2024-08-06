From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] emacsPackages.lspce-module: pull from emacsPackages.lspce
Date: Tue, 06 Aug 2024 03:08:43 +0000
Message-ID: <332629.patch.223ab4353424@nixpkgs.nixlore.dev>
In-Reply-To: <332629@nixpkgs.nixlore.dev>
References: <332629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332629/commits/223ab4353424af7fbef7ec4b7754a12a9f2a1fee
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there is a compelling reason to override lspce-module in
emacsPackages.lspce, it makes sense to treat it as input parameter, rather than
an implementation detail.
---
 .../manual-packages/lspce-module/package.nix  | 45 +++++++++++++++++++
 .../manual-packages/lspce/module.nix          | 40 -----------------
 .../manual-packages/lspce/package.nix         | 12 +----
 3 files changed, 47 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce-module/package.nix
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce-module/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce-module/package.nix
new file mode 100644
index 000000000000..6207fbe947f9
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce-module/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "lspce-module";
+  version = "1.1.0-unstable-2024-07-14";
+
+  src = fetchFromGitHub {
+    owner = "zbelial";
+    repo = "lspce";
+    rev = "fd320476df89cfd5d10f1b70303c891d3b1e3c81";
+    hash = "sha256-KnERYq/CvJhJIdQkpH/m82t9KFMapPl+CyZkYyujslU=";
+  };
+
+  cargoHash = "sha256-I2OobRu1hc6xc4bRrIO1FImPYBbFy1jXPcTsivbbskk=";
+
+  checkFlags = [
+    # flaky test
+    "--skip=msg::tests::serialize_request_with_null_params"
+  ];
+
+  # rename module without changing either suffix or location
+  # use for loop because there seems to be two modules on darwin systems
+  # https://github.com/zbelial/lspce/issues/7#issue-1783708570
+  postInstall = ''
+    for f in $out/lib/*; do
+      mv --verbose $f $out/lib/lspce-module.''${f##*.}
+    done
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  };
+
+  meta = {
+    homepage = "https://github.com/zbelial/lspce";
+    description = "LSP Client for Emacs implemented as a module using Rust";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix
deleted file mode 100644
index 1a1f8612f64e..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/module.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "lspce-module";
-  version = "1.1.0-unstable-2024-07-14";
-
-  src = fetchFromGitHub {
-    owner = "zbelial";
-    repo = "lspce";
-    rev = "fd320476df89cfd5d10f1b70303c891d3b1e3c81";
-    hash = "sha256-KnERYq/CvJhJIdQkpH/m82t9KFMapPl+CyZkYyujslU=";
-  };
-
-  cargoHash = "sha256-I2OobRu1hc6xc4bRrIO1FImPYBbFy1jXPcTsivbbskk=";
-
-  checkFlags = [
-    # flaky test
-    "--skip=msg::tests::serialize_request_with_null_params"
-  ];
-
-  # rename module without changing either suffix or location
-  # use for loop because there seems to be two modules on darwin systems
-  # https://github.com/zbelial/lspce/issues/7#issue-1783708570
-  postInstall = ''
-    for f in $out/lib/*; do
-      mv --verbose $f $out/lib/lspce-module.''${f##*.}
-    done
-  '';
-
-  meta = {
-    homepage = "https://github.com/zbelial/lspce";
-    description = "LSP Client for Emacs implemented as a module using Rust";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
index 78325d90bf78..892631e7c797 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
@@ -1,16 +1,12 @@
 {
   lib,
-  callPackage,
   f,
+  lspce-module,
   markdown-mode,
   melpaBuild,
-  nix-update-script,
   yasnippet,
 }:
 
-let
-  lspce-module = callPackage ./module.nix { };
-in
 melpaBuild {
   pname = "lspce";
   inherit (lspce-module) version src meta;
@@ -21,14 +17,10 @@ melpaBuild {
     yasnippet
   ];
 
-  # to compile lspce.el, it needs lspce-module.so
+  # lspce-module.so is needed to compile lspce.el
   files = ''(:defaults "${lib.getLib lspce-module}/lib/lspce-module.*")'';
 
   passthru = {
     inherit lspce-module;
-    updateScript = nix-update-script {
-      attrPath = "emacsPackages.lspce.lspce-module";
-      extraArgs = [ "--version=branch" ];
-    };
   };
 }
