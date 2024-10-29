From: "nartsisss" <nartsiss+git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hexyl: move to pkgs/by-name
Date: Tue, 29 Oct 2024 22:56:55 +0000
Message-ID: <352223.patch.8e8ae12610ac@nixpkgs.nixlore.dev>
In-Reply-To: <352223@nixpkgs.nixlore.dev>
References: <352223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352223/commits/8e8ae12610acb7f349626e44adb392223df1cc11
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexyl/package.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/tools/misc/hexyl/default.nix | 30 ------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 30 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/he/hexyl/package.nix
 delete mode 100644 pkgs/tools/misc/hexyl/default.nix

diff --git a/pkgs/by-name/he/hexyl/package.nix b/pkgs/by-name/he/hexyl/package.nix
new file mode 100644
index 000000000000..e8be44162b7a
--- /dev/null
+++ b/pkgs/by-name/he/hexyl/package.nix
@@ -0,0 +1,30 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hexyl";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "sharkdp";
+    repo = "hexyl";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-v/mB0W/AyoJSoK00pqxpfMGZR/4DkkTCnPU6eorl/GI=";
+  };
+
+  cargoHash = "sha256-QaOp7dCXfkIpxAJ+J+Pt9op3uj+LYoYvR78BmHBgnqE=";
+
+  meta = with lib; {
+    description = "Command-line hex viewer";
+    longDescription = ''
+      `hexyl` is a simple hex viewer for the terminal. It uses a colored
+      output to distinguish different categories of bytes (NULL bytes,
+      printable ASCII characters, ASCII whitespace characters, other ASCII
+      characters and non-ASCII).
+    '';
+    homepage = "https://github.com/sharkdp/hexyl";
+    changelog = "https://github.com/sharkdp/hexyl/blob/v${version}/CHANGELOG.md";
+    license = with licenses; [ asl20 /* or */ mit ];
+    maintainers = with maintainers; [ dywedir figsoda SuperSandro2000 ];
+    mainProgram = "hexyl";
+  };
+}
diff --git a/pkgs/tools/misc/hexyl/default.nix b/pkgs/tools/misc/hexyl/default.nix
deleted file mode 100644
index e8be44162b7a..000000000000
--- a/pkgs/tools/misc/hexyl/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "hexyl";
-  version = "0.15.0";
-
-  src = fetchFromGitHub {
-    owner = "sharkdp";
-    repo = "hexyl";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-v/mB0W/AyoJSoK00pqxpfMGZR/4DkkTCnPU6eorl/GI=";
-  };
-
-  cargoHash = "sha256-QaOp7dCXfkIpxAJ+J+Pt9op3uj+LYoYvR78BmHBgnqE=";
-
-  meta = with lib; {
-    description = "Command-line hex viewer";
-    longDescription = ''
-      `hexyl` is a simple hex viewer for the terminal. It uses a colored
-      output to distinguish different categories of bytes (NULL bytes,
-      printable ASCII characters, ASCII whitespace characters, other ASCII
-      characters and non-ASCII).
-    '';
-    homepage = "https://github.com/sharkdp/hexyl";
-    changelog = "https://github.com/sharkdp/hexyl/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = with maintainers; [ dywedir figsoda SuperSandro2000 ];
-    mainProgram = "hexyl";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a5d3b090784..2b2eb8aa4b4b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5161,8 +5161,6 @@ with pkgs;
 
   hexio = callPackage ../development/tools/hexio { };
 
-  hexyl = callPackage ../tools/misc/hexyl { };
-
   hid-listen = callPackage ../tools/misc/hid-listen { };
 
   hid-tools = callPackage ../tools/misc/hid-tools { };
