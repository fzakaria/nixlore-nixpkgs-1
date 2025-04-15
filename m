From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wiki-tui: Migrate to by-name (remove top-level entry)
Date: Tue, 15 Apr 2025 22:03:37 +0000
Message-ID: <399003.patch.3d87978b458d@nixpkgs.nixlore.dev>
In-Reply-To: <399003@nixpkgs.nixlore.dev>
References: <399003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399003/commits/3d87978b458dccabe9f188d513b3afaffda8ad1f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename pkgs/misc/wiki-tui/default.nix to pkgs/by-name/wi/wiki-tui/package.nix
---
 pkgs/by-name/wi/wiki-tui/package.nix | 45 ++++++++++++++++++++++++++++
 pkgs/misc/wiki-tui/default.nix       | 45 ----------------------------
 pkgs/top-level/all-packages.nix      |  4 ---
 3 files changed, 45 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/wi/wiki-tui/package.nix
 delete mode 100644 pkgs/misc/wiki-tui/default.nix

diff --git a/pkgs/by-name/wi/wiki-tui/package.nix b/pkgs/by-name/wi/wiki-tui/package.nix
new file mode 100644
index 000000000000..2f9919ed7d42
--- /dev/null
+++ b/pkgs/by-name/wi/wiki-tui/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  ncurses,
+  openssl,
+  pkg-config,
+  Security,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "wiki-tui";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "Builditluc";
+    repo = "wiki-tui";
+    rev = "v${version}";
+    hash = "sha256-eTDxRrTP9vX7F1lmDCuF6g1pfaZChqB8Pv1kfrd7I9w=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    ncurses
+    openssl
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Pe6mNbn4GFjhpFZeWMlaRt7Bj5BLiIy789hXWkII2ps=";
+
+  meta = with lib; {
+    description = "Simple and easy to use Wikipedia Text User Interface";
+    homepage = "https://github.com/builditluc/wiki-tui";
+    changelog = "https://github.com/Builditluc/wiki-tui/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      lom
+      builditluc
+      matthiasbeyer
+    ];
+    mainProgram = "wiki-tui";
+  };
+}
diff --git a/pkgs/misc/wiki-tui/default.nix b/pkgs/misc/wiki-tui/default.nix
deleted file mode 100644
index 2f9919ed7d42..000000000000
--- a/pkgs/misc/wiki-tui/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  ncurses,
-  openssl,
-  pkg-config,
-  Security,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "wiki-tui";
-  version = "0.9.1";
-
-  src = fetchFromGitHub {
-    owner = "Builditluc";
-    repo = "wiki-tui";
-    rev = "v${version}";
-    hash = "sha256-eTDxRrTP9vX7F1lmDCuF6g1pfaZChqB8Pv1kfrd7I9w=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    ncurses
-    openssl
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-Pe6mNbn4GFjhpFZeWMlaRt7Bj5BLiIy789hXWkII2ps=";
-
-  meta = with lib; {
-    description = "Simple and easy to use Wikipedia Text User Interface";
-    homepage = "https://github.com/builditluc/wiki-tui";
-    changelog = "https://github.com/Builditluc/wiki-tui/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      lom
-      builditluc
-      matthiasbeyer
-    ];
-    mainProgram = "wiki-tui";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b03ffcc2e61f..2021732f8cd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19203,10 +19203,6 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  wiki-tui = callPackage ../misc/wiki-tui {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   winePackagesFor =
     wineBuild:
     lib.makeExtensible (
