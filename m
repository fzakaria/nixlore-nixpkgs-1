From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dua: move to by-name
Date: Mon, 04 Nov 2024 08:35:23 +0000
Message-ID: <353603.patch.1ad791cca79c@nixpkgs.nixlore.dev>
In-Reply-To: <353603@nixpkgs.nixlore.dev>
References: <353603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353603/commits/1ad791cca79ca630d81e27b222e5a54a5a5447f8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dua/package.nix | 40 +++++++++++++++++++++++++++++++++
 pkgs/tools/misc/dua/default.nix | 40 ---------------------------------
 pkgs/top-level/all-packages.nix |  2 --
 3 files changed, 40 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/du/dua/package.nix
 delete mode 100644 pkgs/tools/misc/dua/default.nix

diff --git a/pkgs/by-name/du/dua/package.nix b/pkgs/by-name/du/dua/package.nix
new file mode 100644
index 000000000000..67a897403bd7
--- /dev/null
+++ b/pkgs/by-name/du/dua/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, stdenv
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dua";
+  version = "2.29.3";
+
+  src = fetchFromGitHub {
+    owner = "Byron";
+    repo = "dua-cli";
+    rev = "v${version}";
+    hash = "sha256-cxMims1b4zOmpRZSn9rovUCnUT66omgNYjDJWuIDnSk=";
+    # Remove unicode file names which leads to different checksums on HFS+
+    # vs. other filesystems because of unicode normalisation.
+    postFetch = ''
+      rm -r $out/tests/fixtures
+    '';
+  };
+
+  cargoHash = "sha256-/7A1XW6EbOQpXeAlsOe1YoY6MdBQ3kC98TTBMs3Zfy8=";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.Foundation
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Tool to conveniently learn about the disk usage of directories";
+    homepage = "https://github.com/Byron/dua-cli";
+    changelog = "https://github.com/Byron/dua-cli/blob/v${version}/CHANGELOG.md";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ figsoda killercup ];
+    mainProgram = "dua";
+  };
+}
diff --git a/pkgs/tools/misc/dua/default.nix b/pkgs/tools/misc/dua/default.nix
deleted file mode 100644
index 67a897403bd7..000000000000
--- a/pkgs/tools/misc/dua/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, stdenv
-, darwin
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "dua";
-  version = "2.29.3";
-
-  src = fetchFromGitHub {
-    owner = "Byron";
-    repo = "dua-cli";
-    rev = "v${version}";
-    hash = "sha256-cxMims1b4zOmpRZSn9rovUCnUT66omgNYjDJWuIDnSk=";
-    # Remove unicode file names which leads to different checksums on HFS+
-    # vs. other filesystems because of unicode normalisation.
-    postFetch = ''
-      rm -r $out/tests/fixtures
-    '';
-  };
-
-  cargoHash = "sha256-/7A1XW6EbOQpXeAlsOe1YoY6MdBQ3kC98TTBMs3Zfy8=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.Foundation
-  ];
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Tool to conveniently learn about the disk usage of directories";
-    homepage = "https://github.com/Byron/dua-cli";
-    changelog = "https://github.com/Byron/dua-cli/blob/v${version}/CHANGELOG.md";
-    license = with licenses; [ mit ];
-    maintainers = with maintainers; [ figsoda killercup ];
-    mainProgram = "dua";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55968eed1355..f1ec0d5c3280 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4704,8 +4704,6 @@ with pkgs;
 
   dtrx = callPackage ../tools/compression/dtrx { };
 
-  dua = callPackage ../tools/misc/dua { };
-
   duf = callPackage ../tools/misc/duf { };
 
   dum = callPackage ../development/tools/dum { };
