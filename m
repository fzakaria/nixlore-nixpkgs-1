From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-quickfix: move to pkgs/by-name
Date: Sat, 29 Mar 2025 17:55:22 +0000
Message-ID: <394388.patch.734527b119e6@nixpkgs.nixlore.dev>
In-Reply-To: <394388@nixpkgs.nixlore.dev>
References: <394388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394388/commits/734527b119e61a7d6b1916d18953a785bc37c96b
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-quickfix/default.nix                  | 47 -------------------
 pkgs/by-name/gi/git-quickfix/package.nix      | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-quickfix/default.nix
 create mode 100644 pkgs/by-name/gi/git-quickfix/package.nix

diff --git a/pkgs/applications/version-management/git-quickfix/default.nix b/pkgs/applications/version-management/git-quickfix/default.nix
deleted file mode 100644
index 3649ffb7d400..000000000000
--- a/pkgs/applications/version-management/git-quickfix/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  libiconv,
-  openssl,
-  pkg-config,
-  rustPlatform,
-  stdenv,
-  zlib,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "git-quickfix";
-  version = "0.1.0";
-
-  src = fetchFromGitHub {
-    owner = "siedentop";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-IAjet/bDG/Hf/whS+yrEQSquj8s5DEmFis+5ysLLuxs=";
-  };
-
-  doCheck = false;
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      libiconv
-      zlib
-    ];
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-2VhbvhGeQHAbQLW0iBAgl0ICAX/X+PnwcGdodJG2Hsw=";
-
-  meta = with lib; {
-    description = "Quickfix allows you to commit changes in your git repository to a new branch without leaving the current branch";
-    homepage = "https://github.com/siedentop/git-quickfix";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [
-      cafkafk
-      matthiasbeyer
-    ];
-    mainProgram = "git-quickfix";
-  };
-}
diff --git a/pkgs/by-name/gi/git-quickfix/package.nix b/pkgs/by-name/gi/git-quickfix/package.nix
new file mode 100644
index 000000000000..3649ffb7d400
--- /dev/null
+++ b/pkgs/by-name/gi/git-quickfix/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  libiconv,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "git-quickfix";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "siedentop";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-IAjet/bDG/Hf/whS+yrEQSquj8s5DEmFis+5ysLLuxs=";
+  };
+
+  doCheck = false;
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libiconv
+      zlib
+    ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-2VhbvhGeQHAbQLW0iBAgl0ICAX/X+PnwcGdodJG2Hsw=";
+
+  meta = with lib; {
+    description = "Quickfix allows you to commit changes in your git repository to a new branch without leaving the current branch";
+    homepage = "https://github.com/siedentop/git-quickfix";
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = with maintainers; [
+      cafkafk
+      matthiasbeyer
+    ];
+    mainProgram = "git-quickfix";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd4bc00a41de..8c4582fb4968 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1191,8 +1191,6 @@ with pkgs;
 
   git-publish = python3Packages.callPackage ../applications/version-management/git-publish { };
 
-  git-quickfix = callPackage ../applications/version-management/git-quickfix { };
-
   git-recent = callPackage ../applications/version-management/git-recent {
     util-linux = if stdenv.hostPlatform.isLinux then util-linuxMinimal else util-linux;
   };
