From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tealdeer: move to pkgs/by-name
Date: Sat, 07 Dec 2024 17:03:21 +0000
Message-ID: <362874.patch.bffe151d3913@nixpkgs.nixlore.dev>
In-Reply-To: <362874@nixpkgs.nixlore.dev>
References: <362874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362874/commits/bffe151d39139cd40f933a9e30dcd645ae90e58c
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tealdeer/package.nix | 52 ++++++++++++++++++++++++++++
 pkgs/tools/misc/tealdeer/default.nix | 52 ----------------------------
 pkgs/top-level/all-packages.nix      |  4 ---
 3 files changed, 52 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/te/tealdeer/package.nix
 delete mode 100644 pkgs/tools/misc/tealdeer/default.nix

diff --git a/pkgs/by-name/te/tealdeer/package.nix b/pkgs/by-name/te/tealdeer/package.nix
new file mode 100644
index 000000000000..51d43799621e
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
+  version = "1.7.1";
+
+  src = fetchFromGitHub {
+    owner = "dbrgn";
+    repo = "tealdeer";
+    rev = "v${version}";
+    hash = "sha256-UYOAj6ft6FHQz06A+K2K+bK3WXQnF5U7TuN95WIXj+M=";
+  };
+
+  cargoHash = "sha256-ZKaq/JqH/Y2Cs9LLnlt1Gawe4R+kvS3vpUcNK95uujk=";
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
index 2de33cdd09b0..000000000000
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
-  version = "1.7.1";
-
-  src = fetchFromGitHub {
-    owner = "dbrgn";
-    repo = "tealdeer";
-    rev = "v${version}";
-    hash = "sha256-UYOAj6ft6FHQz06A+K2K+bK3WXQnF5U7TuN95WIXj+M=";
-  };
-
-  cargoHash = "sha256-ZKaq/JqH/Y2Cs9LLnlt1Gawe4R+kvS3vpUcNK95uujk=";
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
index ea5a92dd4be6..ac662b01aa8b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3229,10 +3229,6 @@ with pkgs;
 
   schleuder-cli = callPackage ../tools/security/schleuder/cli { };
 
-  tealdeer = callPackage ../tools/misc/tealdeer {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   teamocil = callPackage ../tools/misc/teamocil { };
 
   tsm-client-withGui = callPackage ../by-name/ts/tsm-client/package.nix { enableGui = true; };
