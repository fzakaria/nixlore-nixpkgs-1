From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsPackages.lspce-module: combine both files
Date: Tue, 06 Aug 2024 03:08:45 +0000
Message-ID: <332629.patch.4ba28ed023b3@nixpkgs.nixlore.dev>
In-Reply-To: <332629@nixpkgs.nixlore.dev>
References: <332629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332629/commits/4ba28ed023b34c7e3a661ae4b359445f1aa5ae93
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is ugly as hell, but at least it is overridable.
---
 .../manual-packages/lspce-module/package.nix  | 45 ------------
 .../manual-packages/lspce/package.nix         | 69 +++++++++++++++----
 2 files changed, 55 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce-module/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce-module/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce-module/package.nix
deleted file mode 100644
index 472b53db0247..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce-module/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  nix-update-script,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "lspce-module";
-  version = "1.1.0-unstable-2024-08-04";
-
-  src = fetchFromGitHub {
-    owner = "zbelial";
-    repo = "lspce";
-    rev = "59b9c0551ee34440d3cc754313ac8076f7076f54";
-    hash = "sha256-VpIsAteBEoENhejS0QqAZRoEYgaDpVCdPqrgrj4OcIU=";
-  };
-
-  cargoHash = "sha256-q0xUOzDRpiAdvtH3rzCOZRYthGR6MvbiXB4a7cDgf9A=";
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
-  passthru = {
-    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-  };
-
-  meta = {
-    homepage = "https://github.com/zbelial/lspce";
-    description = "LSP Client for Emacs implemented as a module using Rust";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
index 892631e7c797..96286283367e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix
@@ -1,26 +1,67 @@
 {
   lib,
   f,
-  lspce-module,
+  fetchFromGitHub,
   markdown-mode,
   melpaBuild,
+  nix-update-script,
+  rustPlatform,
   yasnippet,
 }:
 
-melpaBuild {
-  pname = "lspce";
-  inherit (lspce-module) version src meta;
+let
+  self = melpaBuild {
+    pname = "lspce";
+    version = "1.1.0-unstable-2024-08-04";
 
-  packageRequires = [
-    f
-    markdown-mode
-    yasnippet
-  ];
+    src = fetchFromGitHub {
+      owner = "zbelial";
+      repo = "lspce";
+      rev = "59b9c0551ee34440d3cc754313ac8076f7076f54";
+      hash = "sha256-VpIsAteBEoENhejS0QqAZRoEYgaDpVCdPqrgrj4OcIU=";
+    };
 
-  # lspce-module.so is needed to compile lspce.el
-  files = ''(:defaults "${lib.getLib lspce-module}/lib/lspce-module.*")'';
+    lspce-module = rustPlatform.buildRustPackage {
+      pname = "lspce-module";
+      inherit (self) version src;
 
-  passthru = {
-    inherit lspce-module;
+      cargoHash = "sha256-q0xUOzDRpiAdvtH3rzCOZRYthGR6MvbiXB4a7cDgf9A=";
+
+      checkFlags = [
+        # flaky test
+        "--skip=msg::tests::serialize_request_with_null_params"
+      ];
+
+      # rename module without changing either suffix or location
+      # use for loop because there seems to be two modules on darwin systems
+      # https://github.com/zbelial/lspce/issues/7#issue-1783708570
+      postInstall = ''
+      for f in $out/lib/*; do
+        mv --verbose $f $out/lib/lspce-module.''${f##*.}
+      done
+    '';
+    };
+
+    packageRequires = [
+      f
+      markdown-mode
+      yasnippet
+    ];
+
+    # lspce-module.so is needed to compile lspce.el
+    files = ''(:defaults "${lib.getLib self.lspce-module}/lib/lspce-module.*")'';
+
+    passthru = {
+      updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+    };
+
+    meta = {
+      homepage = "https://github.com/zbelial/lspce";
+      description = "LSP Client for Emacs implemented as a module using Rust";
+      license = lib.licenses.gpl3Only;
+      maintainers = with lib.maintainers; [ AndersonTorres ];
+    };
   };
-}
+in
+self
+
