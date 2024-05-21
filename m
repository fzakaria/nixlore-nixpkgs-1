From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] felix-fm: 2.12.1 -> 2.13.0
Date: Tue, 21 May 2024 22:39:04 +0000
Message-ID: <313500.patch.f556683379ce@nixpkgs.nixlore.dev>
In-Reply-To: <313500@nixpkgs.nixlore.dev>
References: <313500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313500/commits/f556683379ce305fc57ddce2a41adccc796fa7c2
X-GitHub-Login: Sobte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../file-managers/felix-fm/default.nix        | 59 ----------------
 pkgs/by-name/fe/felix-fm/package.nix          | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 69 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/applications/file-managers/felix-fm/default.nix
 create mode 100644 pkgs/by-name/fe/felix-fm/package.nix

diff --git a/pkgs/applications/file-managers/felix-fm/default.nix b/pkgs/applications/file-managers/felix-fm/default.nix
deleted file mode 100644
index 37f03349a47e..000000000000
--- a/pkgs/applications/file-managers/felix-fm/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, bzip2
-, libgit2
-, nix-update-script
-, zlib
-, zstd
-, zoxide
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "felix";
-  version = "2.12.1";
-
-  src = fetchFromGitHub {
-    owner = "kyoheiu";
-    repo = "felix";
-    rev = "v${version}";
-    hash = "sha256-M+auLJeD5rDk5LJfTBg9asZ3J4DHsZG4UGRhXdZZVkc=";
-  };
-
-  cargoHash = "sha256-GzaBaaGjBCz+xd1bpU2cebQvg5DO0qipHwhOerbq+ow=";
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    bzip2
-    libgit2
-    zlib
-    zstd
-  ];
-
-  nativeCheckInputs = [ zoxide ];
-
-  env = {
-    ZSTD_SYS_USE_PKG_CONFIG = true;
-  };
-
-  buildFeatures = [ "zstd/pkg-config" ];
-
-  checkFlags = [
-    # extra test files not shipped with the repository
-    "--skip=functions::tests::test_list_up_contents"
-    "--skip=state::tests::test_has_write_permission"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "A tui file manager with vim-like key mapping";
-    homepage = "https://github.com/kyoheiu/felix";
-    changelog = "https://github.com/kyoheiu/felix/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
-    mainProgram = "fx";
-  };
-}
diff --git a/pkgs/by-name/fe/felix-fm/package.nix b/pkgs/by-name/fe/felix-fm/package.nix
new file mode 100644
index 000000000000..728b3aba99a2
--- /dev/null
+++ b/pkgs/by-name/fe/felix-fm/package.nix
@@ -0,0 +1,69 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, fetchpatch2
+, pkg-config
+, bzip2
+, libgit2
+, nix-update-script
+, zlib
+, zstd
+, zoxide
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "felix";
+  version = "2.13.0";
+
+  src = fetchFromGitHub {
+    owner = "kyoheiu";
+    repo = "felix";
+    rev = "v${version}";
+    hash = "sha256-7KuL3YkKhjcZSMSipbNITaA9/MGo54f3lz3fVOgy52s=";
+  };
+
+  cargoPatches = [
+    # https://github.com/kyoheiu/felix/pull/292
+    (fetchpatch2 {
+      name = "update-cargo.lock-for-2.13.0.patch";
+      url = "https://github.com/kyoheiu/felix/commit/5085b147103878ee8138d4fcf7b204223ba2c3eb.patch";
+      hash = "sha256-7Bga9hcJCXExA/jnrR/HuZgOOVBbWs1tdTwxldcvdU8=";
+    })
+  ];
+
+  cargoHash = "sha256-FX3AsahU5ZLMuylwo1jihP9G4Dw1SFv1oMXcuOqDTF8=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    bzip2
+    libgit2
+    zlib
+    zstd
+  ];
+
+  nativeCheckInputs = [ zoxide ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  buildFeatures = [ "zstd/pkg-config" ];
+
+  checkFlags = [
+    # extra test files not shipped with the repository
+    "--skip=functions::tests::test_list_up_contents"
+    "--skip=state::tests::test_has_write_permission"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "A tui file manager with vim-like key mapping";
+    homepage = "https://github.com/kyoheiu/felix";
+    changelog = "https://github.com/kyoheiu/felix/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+    mainProgram = "fx";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6187661457c8..0b3c60e54bcd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2897,8 +2897,6 @@ with pkgs;
     inherit (qt5) wrapQtAppsHook;
   };
 
-  felix-fm = callPackage ../applications/file-managers/felix-fm { };
-
   krusader = libsForQt5.callPackage ../applications/file-managers/krusader { };
 
   lesscpy = callPackage ../development/compilers/lesscpy { };
