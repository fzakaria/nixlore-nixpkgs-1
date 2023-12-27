From: "Samuel Rivas" <s.rivas-gonzalez@klarna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] copilot: init at d4fa14cea818e041b4a536c5052cf6d28c7223d7
Date: Wed, 27 Dec 2023 13:06:56 +0000
Message-ID: <277103.patch.feaa48eb3c56@nixpkgs.nixlore.dev>
In-Reply-To: <277103@nixpkgs.nixlore.dev>
References: <277103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277103/commits/feaa48eb3c5655e4b8a235a11c6fefda4dfd9d02
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages.nix  |  2 +-
 .../manual-packages/copilot-el/default.nix    | 38 -------------------
 .../manual-packages/copilot/default.nix       | 38 +++++++++++++++++++
 3 files changed, 39 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot-el/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index c534833bf9ae..ac989000ba6f 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -21,7 +21,7 @@ in
 
   control-lock = callPackage ./manual-packages/control-lock { };
 
-  copilot-el = callPackage ./manual-packages/copilot-el { };
+  copilot = callPackage ./manual-packages/copilot { };
 
   ebuild-mode = callPackage ./manual-packages/ebuild-mode { };
 
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot-el/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot-el/default.nix
deleted file mode 100644
index a252660fe7c3..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot-el/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  dash,
-  editorconfig,
-  emacs,
-  fetchFromGitHub,
-  nodejs,
-  s,
-  trivialBuild,
-}:
-trivialBuild {
-  pname = "copilot-el";
-  version = "unstable-2023-12-26";
-  src = fetchFromGitHub {
-    owner = "zerolfx";
-    repo = "copilot.el";
-    rev = "d4fa14cea818e041b4a536c5052cf6d28c7223d7";
-    sha256 = "sha256-Tzs0Dawqa+OD0RSsf66ORbH6MdBp7BMXX7z+5UuNwq4=";
-  };
-  packageRequires = [
-    dash
-    editorconfig
-    nodejs
-    s
-  ];
-  postInstall = ''
-    cp -r $src/dist $LISPDIR
-  '';
-
-  meta = {
-    description = "An unofficial copilot plugin for Emacs";
-    homepage = "https://github.com/zerolfx/copilot.el";
-    platforms = [
-      "x86_64-darwin"
-      "x86_64-linux"
-      "x86_64-windows"
-    ];
-  };
-}
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
new file mode 100644
index 000000000000..a252660fe7c3
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
@@ -0,0 +1,38 @@
+{
+  dash,
+  editorconfig,
+  emacs,
+  fetchFromGitHub,
+  nodejs,
+  s,
+  trivialBuild,
+}:
+trivialBuild {
+  pname = "copilot-el";
+  version = "unstable-2023-12-26";
+  src = fetchFromGitHub {
+    owner = "zerolfx";
+    repo = "copilot.el";
+    rev = "d4fa14cea818e041b4a536c5052cf6d28c7223d7";
+    sha256 = "sha256-Tzs0Dawqa+OD0RSsf66ORbH6MdBp7BMXX7z+5UuNwq4=";
+  };
+  packageRequires = [
+    dash
+    editorconfig
+    nodejs
+    s
+  ];
+  postInstall = ''
+    cp -r $src/dist $LISPDIR
+  '';
+
+  meta = {
+    description = "An unofficial copilot plugin for Emacs";
+    homepage = "https://github.com/zerolfx/copilot.el";
+    platforms = [
+      "x86_64-darwin"
+      "x86_64-linux"
+      "x86_64-windows"
+    ];
+  };
+}
