From: "Merlin Humml" <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typos: move to by-name and formatting
Date: Tue, 01 Oct 2024 10:53:18 +0000
Message-ID: <345681.patch.4f9cbe839b70@nixpkgs.nixlore.dev>
In-Reply-To: <345681@nixpkgs.nixlore.dev>
References: <345681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345681/commits/4f9cbe839b70e6b04941db17f517643368c86146
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typos/package.nix        | 34 ++++++++++++++++++++++++
 pkgs/development/tools/typos/default.nix | 24 -----------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 34 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/ty/typos/package.nix
 delete mode 100644 pkgs/development/tools/typos/default.nix

diff --git a/pkgs/by-name/ty/typos/package.nix b/pkgs/by-name/ty/typos/package.nix
new file mode 100644
index 000000000000..27d1dd7eb8b9
--- /dev/null
+++ b/pkgs/by-name/ty/typos/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "typos";
+  version = "1.24.6";
+
+  src = fetchFromGitHub {
+    owner = "crate-ci";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-EaifxKLvjfJi2DLvv6yc9JEcaYuZT0vlQriOhmtYY7s=";
+  };
+
+  cargoHash = "sha256-6z7W9nlYHB7iCv/16KeKF2ryYpsy0dKjhgbfpk3tBXs=";
+
+  meta = with lib; {
+    description = "Source code spell checker";
+    mainProgram = "typos";
+    homepage = "https://github.com/crate-ci/typos";
+    changelog = "https://github.com/crate-ci/typos/blob/${src.rev}/CHANGELOG.md";
+    license = with licenses; [
+      asl20 # or
+      mit
+    ];
+    maintainers = with maintainers; [
+      figsoda
+      mgttlinger
+    ];
+  };
+}
diff --git a/pkgs/development/tools/typos/default.nix b/pkgs/development/tools/typos/default.nix
deleted file mode 100644
index 4b2e9d7522f0..000000000000
--- a/pkgs/development/tools/typos/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "typos";
-  version = "1.24.6";
-
-  src = fetchFromGitHub {
-    owner = "crate-ci";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-EaifxKLvjfJi2DLvv6yc9JEcaYuZT0vlQriOhmtYY7s=";
-  };
-
-  cargoHash = "sha256-6z7W9nlYHB7iCv/16KeKF2ryYpsy0dKjhgbfpk3tBXs=";
-
-  meta = with lib; {
-    description = "Source code spell checker";
-    mainProgram = "typos";
-    homepage = "https://github.com/crate-ci/typos";
-    changelog = "https://github.com/crate-ci/typos/blob/${src.rev}/CHANGELOG.md";
-    license = with licenses; [ asl20 /* or */ mit ];
-    maintainers = with maintainers; [ figsoda mgttlinger ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 271c5ee0343d..82f4e4a94550 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13238,8 +13238,6 @@ with pkgs;
 
   typesense = callPackage ../servers/search/typesense { };
 
-  typos = callPackage ../development/tools/typos { };
-
   tz = callPackage ../tools/misc/tz { };
 
   u9fs = callPackage ../servers/u9fs { };
