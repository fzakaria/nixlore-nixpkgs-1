From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tealdeer: move to pkgs/by-name
Date: Sat, 07 Dec 2024 20:03:39 +0000
Message-ID: <362918.patch.67b86c1f47f7@nixpkgs.nixlore.dev>
In-Reply-To: <362918@nixpkgs.nixlore.dev>
References: <362918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362918/commits/67b86c1f47f7b4ed85e35a49aaec7b9927af8783
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bffe151d39139cd40f933a9e30dcd645ae90e58c)
---
 pkgs/by-name/te/tealdeer/package.nix | 52 ++++++++++++++++++++++++++++
 pkgs/tools/misc/tealdeer/default.nix | 52 ----------------------------
 pkgs/top-level/all-packages.nix      |  4 ---
 3 files changed, 52 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/te/tealdeer/package.nix
 delete mode 100644 pkgs/tools/misc/tealdeer/default.nix

diff --git a/pkgs/by-name/te/tealdeer/package.nix b/pkgs/by-name/te/tealdeer/package.nix
new file mode 100644
index 000000000000..24edef2df493
--- /dev/null
+++ b/pkgs/by-name/te/tealdeer/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, installShellFiles
+, apple-sdk_11
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tealdeer";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "dbrgn";
+    repo = "tealdeer";
+    rev = "v${version}";
+    hash = "sha256-7Wavhl5irQU9OV7+dslrIQEAcsaqJZ/jWmxaCyTBsEs=";
+  };
+
+  cargoHash = "sha256-WCbpwvCXm54/Cv+TscaqseWzTUd8V1DxmS30fUZZTwI=";
+
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd tldr \
+      --bash completion/bash_tealdeer \
+      --fish completion/fish_tealdeer \
+      --zsh completion/zsh_tealdeer
+  '';
+
+  # Disable tests that require Internet access:
+  checkFlags = [
+    "--skip test_autoupdate_cache"
+    "--skip test_create_cache_directory_path"
+    "--skip test_pager_flag_enable"
+    "--skip test_quiet_cache"
+    "--skip test_quiet_failures"
+    "--skip test_quiet_old_cache"
+    "--skip test_spaces_find_command"
+    "--skip test_update_cache"
+  ];
+
+  meta = with lib; {
+    description = "Very fast implementation of tldr in Rust";
+    homepage = "https://github.com/dbrgn/tealdeer";
+    maintainers = with maintainers; [ davidak newam mfrw ];
+    license = with licenses; [ asl20 mit ];
+    mainProgram = "tldr";
+  };
+}
diff --git a/pkgs/tools/misc/tealdeer/default.nix b/pkgs/tools/misc/tealdeer/default.nix
deleted file mode 100644
index 428c235e394d..000000000000
--- a/pkgs/tools/misc/tealdeer/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, installShellFiles
-, Security
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "tealdeer";
-  version = "1.7.0";
-
-  src = fetchFromGitHub {
-    owner = "dbrgn";
-    repo = "tealdeer";
-    rev = "v${version}";
-    hash = "sha256-7Wavhl5irQU9OV7+dslrIQEAcsaqJZ/jWmxaCyTBsEs=";
-  };
-
-  cargoHash = "sha256-WCbpwvCXm54/Cv+TscaqseWzTUd8V1DxmS30fUZZTwI=";
-
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    installShellCompletion --cmd tldr \
-      --bash completion/bash_tealdeer \
-      --fish completion/fish_tealdeer \
-      --zsh completion/zsh_tealdeer
-  '';
-
-  # Disable tests that require Internet access:
-  checkFlags = [
-    "--skip test_autoupdate_cache"
-    "--skip test_create_cache_directory_path"
-    "--skip test_pager_flag_enable"
-    "--skip test_quiet_cache"
-    "--skip test_quiet_failures"
-    "--skip test_quiet_old_cache"
-    "--skip test_spaces_find_command"
-    "--skip test_update_cache"
-  ];
-
-  meta = with lib; {
-    description = "Very fast implementation of tldr in Rust";
-    homepage = "https://github.com/dbrgn/tealdeer";
-    maintainers = with maintainers; [ davidak newam mfrw ];
-    license = with licenses; [ asl20 mit ];
-    mainProgram = "tldr";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11b96d66c1e6..d9ab4782024d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3282,10 +3282,6 @@ with pkgs;
 
   schleuder-cli = callPackage ../tools/security/schleuder/cli { };
 
-  tealdeer = callPackage ../tools/misc/tealdeer {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   teamocil = callPackage ../tools/misc/teamocil { };
 
   tsm-client-withGui = callPackage ../by-name/ts/tsm-client/package.nix { enableGui = true; };
