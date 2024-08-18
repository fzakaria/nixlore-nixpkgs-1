From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] htop-vim: migrate to by-name
Date: Sun, 18 Aug 2024 03:13:54 +0000
Message-ID: <335500.patch.b10bbe34f32b@nixpkgs.nixlore.dev>
In-Reply-To: <335500@nixpkgs.nixlore.dev>
References: <335500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335500/commits/b10bbe34f32bf33b0263229ae440f8f1ec819fe1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htop-vim/package.nix | 21 +++++++++++++++++++++
 pkgs/tools/system/htop/htop-vim.nix  | 21 ---------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 21 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/ht/htop-vim/package.nix
 delete mode 100644 pkgs/tools/system/htop/htop-vim.nix

diff --git a/pkgs/by-name/ht/htop-vim/package.nix b/pkgs/by-name/ht/htop-vim/package.nix
new file mode 100644
index 000000000000..6dfb72c8ca75
--- /dev/null
+++ b/pkgs/by-name/ht/htop-vim/package.nix
@@ -0,0 +1,21 @@
+{ lib, htop, fetchFromGitHub }:
+
+htop.overrideAttrs (oldAttrs: rec {
+  pname = "htop-vim";
+  version = "unstable-2023-02-16";
+
+  src = fetchFromGitHub {
+    owner = "KoffeinFlummi";
+    repo = pname;
+    rev = "b2b58f8f152343b70c33b79ba51a298024278621";
+    hash = "sha256-ZfdBAlnjoy8g6xwrR/i2+dGldMOfLlX6DRlNqB8pkGM=";
+  };
+
+  meta = with lib; {
+    inherit (oldAttrs.meta) platforms license;
+    description = "Interactive process viewer for Linux, with vim-style keybindings";
+    homepage = "https://github.com/KoffeinFlummi/htop-vim";
+    maintainers = with maintainers; [ thiagokokada ];
+    mainProgram = "htop";
+  };
+})
diff --git a/pkgs/tools/system/htop/htop-vim.nix b/pkgs/tools/system/htop/htop-vim.nix
deleted file mode 100644
index 6dfb72c8ca75..000000000000
--- a/pkgs/tools/system/htop/htop-vim.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, htop, fetchFromGitHub }:
-
-htop.overrideAttrs (oldAttrs: rec {
-  pname = "htop-vim";
-  version = "unstable-2023-02-16";
-
-  src = fetchFromGitHub {
-    owner = "KoffeinFlummi";
-    repo = pname;
-    rev = "b2b58f8f152343b70c33b79ba51a298024278621";
-    hash = "sha256-ZfdBAlnjoy8g6xwrR/i2+dGldMOfLlX6DRlNqB8pkGM=";
-  };
-
-  meta = with lib; {
-    inherit (oldAttrs.meta) platforms license;
-    description = "Interactive process viewer for Linux, with vim-style keybindings";
-    homepage = "https://github.com/KoffeinFlummi/htop-vim";
-    maintainers = with maintainers; [ thiagokokada ];
-    mainProgram = "htop";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c30e71f6f5d4..555a0623866e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26420,8 +26420,6 @@ with pkgs;
     inherit (darwin) IOKit;
   };
 
-  htop-vim = callPackage ../tools/system/htop/htop-vim.nix { };
-
   humility = callPackage ../development/tools/rust/humility {
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
